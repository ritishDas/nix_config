{pkgs}:
{
    docker = {
        enable = true;
        package = pkgs.docker_29;
        autoPrune.enable = true;
    };

}

