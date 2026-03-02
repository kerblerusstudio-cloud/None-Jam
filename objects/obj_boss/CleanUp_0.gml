if (ds_exists(ataque1_4_quadrados, ds_type_list)) {
    // Destruir todos os quadrados restantes
    for (var i = 0; i < ds_list_size(ataque1_4_quadrados); i++) {
        var quad = ds_list_find_value(ataque1_4_quadrados, i);
        if (instance_exists(quad)) instance_destroy(quad);
    }
    ds_list_destroy(ataque1_4_quadrados);
}