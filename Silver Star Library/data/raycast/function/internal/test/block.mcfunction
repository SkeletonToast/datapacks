execute at @s anchored eyes run function raycast:block \
    {particle:"particle end_rod",increment_distance:"0.5",max_lifetime:"100",run:"function raycast:internal/test/output"}