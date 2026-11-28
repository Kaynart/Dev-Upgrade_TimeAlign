$ErrorActionPreference = 'Stop'

# Sem TimeAlign
foreach ($pred_len in 96, 192, 384, 720) {
    python -u run.py --task_name long_term_forecast --is_training 1 `
        --root_path ./dataset/ --data_path BE_compatible.csv --data custom --features M --target Prices --freq h `
        --model TimeAlign --model_id "EPEX_BE_sem_720_${pred_len}" `
        --seq_len 720 --label_len 48 --pred_len $pred_len --enc_in 3 --dec_in 3 --c_out 3 `
        --e_layers 2 --d_layers 1 --d_model 32 --d_ff 32 --factor 3 --dropout 0.1 `
        --patch_num 24 --pos 1 --layer_norm 1 --local_margin 0.5 --global_margin 0 `
        --train_epochs 10 --batch_size 32 --learning_rate 0.0005 --seed 2021 `
        --gpu_type cpu --num_workers 0 --itr 1 --loc 0 --glo 0 --w_align 0 --w_recon 0
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

# Com TimeAlign
foreach ($pred_len in 96, 192, 384, 720) {
    python -u run.py --task_name long_term_forecast --is_training 1 `
        --root_path ./dataset/ --data_path BE_compatible.csv --data custom --features M --target Prices --freq h `
        --model TimeAlign --model_id "EPEX_BE_com_720_${pred_len}" `
        --seq_len 720 --label_len 48 --pred_len $pred_len --enc_in 3 --dec_in 3 --c_out 3 `
        --e_layers 2 --d_layers 1 --d_model 32 --d_ff 32 --factor 3 --dropout 0.1 `
        --patch_num 24 --pos 1 --layer_norm 1 --local_margin 0.5 --global_margin 0 `
        --train_epochs 10 --batch_size 32 --learning_rate 0.0005 --seed 2021 `
        --gpu_type cpu --num_workers 0 --itr 1 --loc 1 --glo 1 --w_align 0.1 --w_recon 1
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
