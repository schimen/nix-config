{ config, pkgs, ... }:
{
  systemd = {
    # Write the ip address to the FPGAWS
    services.push-ip-address = {
      description = "Upload ip address to FPGAWS";
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      path = with pkgs; [ iproute2 openssh hostname ];
      serviceConfig = {
        Type = "oneshot";
        User = "simen";
        ExecStart =
        let
          upload_script = pkgs.writeScript "upload-ip-address" ''
            RESULT_PATH="/media/fpgaws/working-storage/schimen/ip-address-$(hostname).txt"
            ip addr | ssh fpgaws -o BatchMode=yes "cat > $RESULT_PATH"
          '';
        in "${pkgs.bash}/bin/bash ${upload_script}";
      };
    };
    # Run every other hour and on boot
    timers.push-ip-address = {
      wantedBy = [ "timers.target" ];
      timerConfig = { OnBootSec = "1min"; OnUnitActiveSec = "2h"; };
    };
  };
}
