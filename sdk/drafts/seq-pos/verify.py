print(
    "seq-pos: production SPOS@37; symbols "
    "sp_dest_audio_init, sp_audio_step, sp_on_store, sp_map, "
    "sp_pos_w, sp_en, sp_len, sp_lfo_pmtr; "
    "USB contributes ot_lfo_pmtr_dest (order 80); "
    "Detour 0x400a2d6a → sp_audio_step; after_store arms enable; "
    "conflicts with playmodes; not catalog-listed"
)
print("seq-pos: lea-free after MOP-61; base owns 0x4000d042; MOP-73 audio_step")
