#!/usr/bin/python3
from mcrcon import MCRcon
from prometheus_client import start_http_server, Gauge
import time
import re

RCON_HOST = "changeme"
RCON_PORT = 25575
RCON_PASSWORD = "changeme"
EXPORTER_PORT = 9225

mc_server_up = Gauge("mc_server_up", "Minecraft server status (1=up, 0=down)")
mc_players_online = Gauge("mc_players_online_count", "Number of players online")
mc_tps = Gauge("mc_tps", "Server TPS")


def get_metrics():
    try:
        with MCRcon(RCON_HOST, RCON_PASSWORD, RCON_PORT) as mcr:
            mc_server_up.set(1)

            list_response = mcr.command("list")
            match = re.search(r"There are (\d+)", list_response)

            mc_players_online.set(int(match.group(1)) if match else 0)

            tps_response = mcr.command("forge tps")
            tps_match = re.search(r"Mean TPS:\s*([\d.]+)", tps_response)
            if tps_match:
                mc_tps.set(float(tps_match.group(1)))
            else:
                print(f"Warning: TPS parse failed, setting 0")
                mc_tps.set(0)

    except Exception as e:
        print(f"Exporter error: {e}")
        mc_server_up.set(0)
        mc_players_online.set(0)
        mc_tps.set(0)


if __name__ == "__main__":
    start_http_server(EXPORTER_PORT)
    print(f"Exporter running on port {EXPORTER_PORT}")
    while True:
        get_metrics()
        time.sleep(15)
