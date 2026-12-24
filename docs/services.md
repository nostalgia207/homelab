# Services

## Docker host (VM 101)

| Service | Purpose |
| --- | --- |
| Jellyfin | Media server |
| Jellyseerr, Radarr, Sonarr, Bazarr, Prowlarr | Library management |
| BookStack | Documentation wiki |

## Monitoring (VM 105), planned

| Service | Purpose |
| --- | --- |
| Prometheus | Collects metrics |
| Grafana | Dashboards |
| Pi-hole | DNS ad blocking |

## Notes

- Everything runs with Docker Compose. Config and data sit in folders on the host, see [compose basics](docker/compose-basics.md).
- Media files are on a separate disk and aren't part of the backups.
