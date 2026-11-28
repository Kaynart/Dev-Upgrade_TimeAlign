model_name=TimeAlign

seq_len=720

lr=0.0005

#  TimeAlign (w_align=0.1) nos 4 horizontes: 96 (4d), 192 (8d), 384 (16d), 720 (30d)
for pred_len in 96 192 384 720
do
  python -u run.py \
    --task_name long_term_forecast \
    --is_training 1 \
    --root_path ./dataset/ \
    --data_path pedestrian_drift.csv \
    --model_id Pedestrian_TimeAlign_${seq_len}_${pred_len} \
    --model $model_name \
    --data custom \
    --features M \
    --target T3 \
    --seq_len $seq_len \
    --label_len 48 \
    --pred_len $pred_len \
    --e_layers 2 \
    --d_layers 1 \
    --factor 3 \
    --enc_in 10 \
    --dec_in 10 \
    --c_out 10 \
    --des 'FullAlign' \
    --d_model 32 \
    --d_ff 32 \
    --train_epochs 10 \
    --learning_rate $lr \
    --dropout 0.1 \
    --w_align 0.1 \
    --loc 1 \
    --glo 1 \
    --patch_num 24 \
    --local_margin 0.5 \
    --num_workers 0 \
    --itr 1
done

# Baselines (DLinear e iTransformer) nos mesmos 4 horizontes
for base_model in DLinear iTransformer
do
  for pred_len in 96 192 384 720
  do
    python -u run.py \
      --task_name long_term_forecast \
      --is_training 1 \
      --root_path ./dataset/ \
      --data_path pedestrian_drift.csv \
      --model_id Pedestrian_${base_model}_${seq_len}_${pred_len} \
      --model $base_model \
      --data custom \
      --features M \
      --target T3 \
      --seq_len $seq_len \
      --label_len 48 \
      --pred_len $pred_len \
      --e_layers 2 \
      --d_layers 1 \
      --factor 3 \
      --enc_in 10 \
      --dec_in 10 \
      --c_out 10 \
      --des 'Baseline' \
      --d_model 128 \
      --d_ff 128 \
      --train_epochs 10 \
      --learning_rate $lr \
      --num_workers 0 \
      --itr 1
  done
done