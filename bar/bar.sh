#!/bin/sh

get_vol() {
	mixer -o 2>/dev/null | awk -F'[= ]' '
		$1 == "vol.volume" { val = int($2 * 100 + 0.5) }
		$1 == "vol.mute"   { mute = $2 }
		END {
			if (mute == "on" || mute == "1")
				print "MUTED"
			else if (val != "")
				print val "%"
			else
				print "?"
		}
	'
}

get_ram() {
    sysctl -n hw.physmem vm.stats.vm.v_page_count vm.stats.vm.v_free_count vm.stats.vm.v_inactive_count vm.stats.vm.v_cache_count 2>/dev/null | awk '
        NR==1 { phys = $1 }
        NR==2 { total_pages = $1 }
        NR==3 { free_pages = $1 }
        NR==4 { inactive_pages = $1 }
        NR==5 { cache_pages = $1 }
        END {
            if (total_pages > 0) {
                used_pages = total_pages - free_pages - inactive_pages - cache_pages
                if (used_pages < 0) used_pages = 0
                printf "%d", int((used_pages * 100) / total_pages + 0.5)
            } else {
                printf "0"
            }
        }
    '
}

while :; do
    vol="$(get_vol)"
    ram="$(get_ram)"
    dt="$(date '+%F %T')"

    xsetroot -name "VOL ${vol} | RAM ${ram}% | ${dt}"
    sleep 1
done
