Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509433;
	b=Y4ZNFJxLilwT0PIF1U2PX5Ty3FbRDRc65WLfKpAv0ngJxmYIPdlI48hkeY06X3OV55x6
	 5Z/L1gTAzI4nzeZeXrIlDwPIuUMysTOvXIm5FKBQm8v2Cc9OnwGT1OMSsshQOYC/69mCC
	 FSVB6kg5dozWtUrJxogN05KPKxUUOIPJ37R544xw5JuzxAkXO880Or2ayDBbig8yFhPXC
	 97ZLWsdGQmH/u0QXxCJBDmSN8Yrj6NI1pAGuD4fT9sW/6HNMRSlYkhED4KzsQAoCRhzVW
	 ZXTLJMWRNgvjyWnTk2PVgDIO6gaVOkIevmZuSmzswA546DXEAECLz+iZEJ1I9MHElaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type;
	bh=JAofS1O6TUiAcNFM1YhO7caJH8SzsogNtky5Bl4wePE=;
	b=hNrHEflcOKRHooBPNk92yELcngnwggqUuLd1Bx68kyfIg2xKeaMvgFdWb2y9D38FHIsv
	 l48bu2PsJvKV2KrPLhhZnEdQucBTU8nlmxecTXDtDOrI4QQwKluSA0Xz1xf2SQ/minlXg
	 I7B2jM2YzC8eV6djwfF/5JEHOsGEtU+G5Ds0+gAYFkKuProJpPhplSITHF0z1TCAq9UtU
	 0J440RJZJ8D+bOv+CQ7vcLK9NUCihTXD3e6Q3HxDjzsaMaSHEIWauoH01H50KnniMaZpA
	 M8ZVRIWFJDBHjhj9ezTGqvnKjg/PDLtpp084e099M0qOS4Biz5fBXBYA9icwOq5kttg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFiceIXW;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF2E606A691
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 01:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF2E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFiceIXW
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7117831eec.1
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 17:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509432; x=1799114232; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JAofS1O6TUiAcNFM1YhO7caJH8SzsogNtky5Bl4wePE=;
        b=hFiceIXW2au31H5gxwnpkvUwGVGYRLEWVJ1LMtC8mgVZdqPgqdUqmXOolbbFcBlfjs
         JcaroNTcnFAndZRRFLMcQqHEAsifsIRWSCceWZ5NGAdZyrZyrnuSyl6PJhSnHWIh8R+s
         1hC+CpDfoLKsGqYqUSrurlaGjZFurQRy0kjIPo7fKKjRokh3T7AAM2fDjVAGg8VieOFk
         n8Ds++gxyEZGIrHxk8IzOeQVACbLRsHUQo625hT101ZjtIA8Rjyc25vOIvRFW+w/5+Nb
         I66AdhenyD/V/GhP6tM9YCOdZVo7ldk3TsVnX2aF0WKZ2mHq2tjRcVLHdNhwmZKfYeBw
         kNog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509432; x=1799114232;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JAofS1O6TUiAcNFM1YhO7caJH8SzsogNtky5Bl4wePE=;
        b=O+eSpigihVwapsmR85UplcM5cKj7724Lv956kZjYPaZHE175fqrNYxgR0r4jmQXi7k
         9IcPuqAR21ACzLgUh/FtGVxdLO0OZn9HXv5DlZ0kRpFGsd/4ChQos+pdaW7ak485gXGX
         vj14Aq71NqDcDDto7IB1ddMlg8CmvbCaIhqWjRQu0Rm5dB8r6mTwFEMGONcO4hUd3Aqy
         35y9f28JfUI4KbZpEsY3ibISpH6GNKYcLYWVJmqp5Ep+Gz+Flqv5060+uzL28yYjSLCQ
         tBrS8Fas+85PFR4B5sMvPx/lo5QOYMo1g9AGenNWLbXUSz6UXhoucsCmJKbERMHVL8Vt
         hsRw==
X-Gm-Message-State: AB4q+uHDRhL/qlwBdz3bEY2xbMccrZmXvy1NkP2onMMaCCr/eMSK0zA8
	zj4KLuzQGCHllLDTEOswi2rgV9mFil9yG8A0ZSb0vcXTFQOhIvUIGiqhq81RGSEfpr4=
X-Gm-Gg: AZFdTZd+GAG01FQ4ZrGvHzz4Kw1Fjpt7MWBIAY5Wk96SNBABc9hfQOfYp4Y0V6Rqc2e
	XmCAGmHsJL7l4vzdG61HqA3QqPSRE9vYMeKlKl0Fl+vmBLJ4r9rt3KkaGagptu+Z7TviraT8aE6
	UfkdE4dlNF5DAEgK5SKcCeV4HVEoMXkSncJsTsIPS7rIttaPel4DJUfg86p2iCSkD2GZjaLclIm
	pUuxyaS/GWAHaT9NXRdv+iniw+qNQM+JBmHO+kJg/tSYHveRp/aioGXNjaAGIS/hThAm8BOTVeC
	4uAjDp0BvGTJI8Zf1mb7buewpWHwIiHL9F0CTzw+MlfvskeWI1F549lzaA0oPKRoic1LvOuJLLe
	DTLHbgQmazu2asRGex0hvJrcGcBF0IJIxB/ayVd3rdydncECQNi6E4RNf8wYkWZdC1SZZl5ZARi
	jLS9PHkQPpU49TvWcQ+uZNGjlMxnu7BHwlUZpKqhztJqXqDQ2nbP6b1SNOyYhFD5rVpEfSU9abE
	svF1lUCeuADRd5TIrNkuhEWEekmCeAQu5mlG9yReL9sS9uoRS6FhTvYJk5jMpIchk4UB8H1Sol3
	K/0B8iNSstB7eWUunnFhX2d1lltTAyUTpRG2wDR1+UriNjSMlk2z3UYnoTXTlx5ybBars2oeXhP
	X+MrXVInEcGnD0Ahrx8FsHT8wFcm42soOvqDC0tU=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr35629378eec.3.1798509431598;
        Mon, 28 Dec 2026 17:57:11 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm65894855eec.16.2026.12.28.17.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:57:10 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [RFC PATCH] btrfs: [draft] fix raid1 fsync durability loss when one mirror temporarily offline followed by an unclean unmount
Date: Mon, 28 Dec 2026 22:57:07 -0300
Message-ID: <179850942743.1387755.7545425638265595100@gmail.com>
In-Reply-To: <20260605102607.23786-1-zhangboyang.id@gmail.com>
References: <20260605102607.23786-1-zhangboyang.id@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============3331899694769420024=="

--===============3331899694769420024==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi,

I can hit this without taking any mirror offline: one failed superblock
write is enough. With your patch the data survives in all cases I
tested.

Three devices, data and metadata raid1c3, on 7.4-rc5:

  - write a file, sync
  - write a second file
  - make the primary superblock of devid 1 (4K at offset 64K) return
    errors
  - fsync the second file: it returns 0, and the kernel logs
      BTRFS warning (device dm-0): lost super block write due to IO error on /dev/mapper/t1 (-5)
      BTRFS error (device dm-0): error writing primary super block to device 1
  - crash, then mount with all three devices working again

The superblocks after the crash:

  devid 1: generation 9, log_root 0
  devid 2: generation 9, log_root 30720000
  devid 3: generation 9, log_root 30720000

The mount succeeds, but the fsynced file is gone. The generations are
equal, so mount keeps the superblock of the first device, here devid 1,
and does not replay the log.

I applied your patch to 7.4-rc5 (it applies with offsets and some fuzz)
and ran the attached script 5 times per case on both kernels, with KASAN
and lockdep enabled:

  superblock write  log on that
  fails on          device       7.4-rc5   7.4-rc5 + patch
  ----------------  -----------  --------  ---------------
  devid 1           none         lost 5/5  ok 5/5
  devid 1           older log    lost 5/5  ok 5/5
  devid 1 and 2     none         lost 5/5  ok 5/5
  devid 1 and 2     older log    lost 5/5  ok 5/5
  devid 3           none         ok 5/5    ok 5/5
  devid 3           older log    ok 5/5    ok 5/5
  no device         -            ok 10/10  ok 10/10

"Older log" means that an earlier fsync in the same transaction
succeeded on all devices, so the device still has the log_root of that
one.

The script does not reboot. It simulates the crash by switching all
devices to dm-error after fsync returns. I checked the first row with a
real VM reset too: lost without the patch (1 run), ok with it (3 runs).

I did not test log tree block reuse within one generation, which you
mention in your mail, or a device that misses more than one update. I
also did not run fstests with the patch.

Are you still working on this? I can turn the script into an fstest.

The tests, the script and this mail were prepared with the help of an AI
assistant (Claude).

--===============3331899694769420024==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="super-fsync-repro.sh"
MIME-Version: 1.0

#!/bin/bash
# Fsynced data lost after a crash if one device misses a superblock write.
#
# usage: super-fsync-repro.sh <1 | 3 | 1,2 | none> [first|second]
#
# The first argument lists the devids whose primary superblock write fails.
#   first   the write fails in the first fsync after a commit (default), so
#           the device has no log root
#   second  one fsync succeeds on all devices and the write fails in the next
#           one, so the device has the log root of the earlier fsync
#
# Exit: 0 fsynced data intact, 1 fsynced data lost, 2 the test did not work.
#
# Needs root, bash, coreutils, btrfs-progs, xfs_io, losetup, and dmsetup with
# the linear and error targets. Uses three sparse 1G files in a new temporary
# directory and touches no other disk. The crash is imitated: after fsync has
# returned, the devices are switched to the error target one after another,
# then the filesystem is unmounted and mounted again on working devices.

set -u -o pipefail
export LC_ALL=C

die() { echo "setup error: $*"; exit 2; }

bad=${1:-}
when=${2:-first}
[[ $bad =~ ^(none|[123](,[123])*)$ ]] || die "first argument: 1, 3, 1,2 or none"
[[ $when =~ ^(first|second)$ ]] || die "second argument: first or second"
[ "$(id -u)" = 0 ] || die "must be root"
for c in mkfs.btrfs btrfs xfs_io dmsetup losetup od sha256sum; do
	command -v $c >/dev/null || die "$c not found"
done
[ $bad = none ] && bad_ids="" || bad_ids=${bad//,/ }

tmp=$(mktemp -d) || die mktemp
mnt=$tmp/mnt
name=$(basename "$tmp")		# unique, also used for the dm names
sectors=$((1024 * 1024 * 2))
loops=("" "" "" "")		# index = devid
have_dm=("" "" "" "")
mounted=

cleanup() {
	if [ -n "$mounted" ] && ! umount "$mnt"; then
		echo "cannot unmount $mnt, leaving everything in place"
		return
	fi
	for i in 1 2 3; do
		if [ -n "${have_dm[$i]}" ] && ! dmsetup remove "$name-$i"; then
			echo "cannot remove $name-$i, leaving the rest in place"
			return
		fi
		[ -z "${loops[$i]}" ] || losetup -d "${loops[$i]}"
		rm -f "$tmp/img$i"
	done
	[ ! -d "$mnt" ] || rmdir "$mnt"
	rmdir "$tmp"
}
trap cleanup EXIT
mkdir "$mnt" || die mkdir

dev() { echo "/dev/mapper/$name-$1"; }

table() {
	local l=${loops[$1]}

	case $2 in
	ok)	echo "0 $sectors linear $l 0" ;;
	super)	# only the 4K at 64K fails
		echo "0 128 linear $l 0"
		echo "128 8 error"
		echo "136 $((sectors - 136)) linear $l 136" ;;
	dead)	echo "0 $sectors error" ;;
	esac
}

create_dm() {
	table $1 ok | dmsetup create "$name-$1" || die "dmsetup create $1"
	have_dm[$1]=1
}

remove_dm() {
	dmsetup remove "$name-$1" || die "dmsetup remove $1"
	have_dm[$1]=
}

switch_dm() {
	dmsetup suspend --nolockfs --noflush "$name-$1" &&
	table $1 $2 | dmsetup load "$name-$1" &&
	dmsetup resume "$name-$1" || die "switching devid $1 to $2"
}

mount_fs() { mount -o commit=300 "$(dev 1)" "$mnt" && mounted=1; }
new_file() { head -c $2 /dev/urandom > "$mnt/$1" || die "writing $1"; }
sum() { sha256sum < "$mnt/$1" | cut -c1-16; }

overwrite() {
	dd if=/dev/urandom of="$mnt/$1" bs=4K count=4 conv=notrunc status=none ||
		die "overwriting $1"
}

# sets gen, root and transid (log_root_transid) from the primary superblock
read_super() {
	local f

	read -r -a f <<< "$(od -An -v --endian=little -t u8 -j $((65536 + 72)) -N 40 "$(dev $1)" | tr "\n" " ")" ||
		die "reading the superblock of devid $1"
	[ ${#f[@]} = 5 ] || die "short superblock read on devid $1"
	gen=${f[0]} root=${f[3]} transid=${f[4]}
}

for i in 1 2 3; do
	truncate -s 1G "$tmp/img$i" || die truncate
	loops[$i]=$(losetup -f --show "$tmp/img$i") || die losetup
	create_dm $i
done
mkfs.btrfs -q -f -d raid1c3 -m raid1c3 "$(dev 1)" "$(dev 2)" "$(dev 3)" || die mkfs
mount_fs || die mount

new_file committed 256K
if [ $when = second ]; then
	new_file earlier 64K
	new_file fsynced 64K
fi
sync -f "$mnt" || die sync
read_super 1
start_gen=$gen
committed=$(sum committed) || die "reading committed"

earlier=
old_root=0
if [ $when = second ]; then
	overwrite earlier
	xfs_io -c fsync "$mnt/earlier" || die "first fsync"
	earlier=$(sum earlier) || die "reading earlier"
	read_super 1
	old_root=$root
	[ $old_root != 0 ] || die "the first fsync did not write a log"
	overwrite fsynced
else
	new_file fsynced 256K
fi
fsynced=$(sum fsynced) || die "reading fsynced"

for i in $bad_ids; do switch_dm $i super; done
xfs_io -c fsync "$mnt/fsynced"
rc=$?
for i in 1 2 3; do switch_dm $i dead; done	# the crash
[ $rc = 0 ] || die "fsync failed, so nothing was promised"

umount "$mnt" || die "umount after the crash"
mounted=
for i in 1 2 3; do remove_dm $i; done
for i in 1 2 3; do create_dm $i; done

# Make sure that the superblocks are in the state this test is about.
for i in 1 2 3; do
	read_super $i
	echo "devid $i: generation $gen log_root $root log_root_transid $transid"
	[ $gen = $start_gen ] || die "a transaction commit came in between"
	if [[ " $bad_ids " == *" $i "* ]]; then
		[ $root = $old_root ] || die "devid $i did not miss the write"
	else
		[ $root != 0 ] && [ $root != $old_root ] || die "devid $i has no new log root"
	fi
done

btrfs device scan "$(dev 1)" "$(dev 2)" "$(dev 3)" >/dev/null || die "device scan"
mount_fs || die "mount after the crash"

lost=
check() {	# <file> <expected checksum>
	local got

	if [ ! -e "$mnt/$1" ]; then
		echo "$1: missing"
		return 1
	fi
	got=$(sum $1) || die "reading $1 after the crash"
	[ "$got" = "$2" ] && echo "$1: intact" && return 0
	echo "$1: old or wrong contents"
	return 1
}
check committed "$committed" || die "the committed file is damaged, this is something else"
[ -z "$earlier" ] || check earlier "$earlier" || lost=1
check fsynced "$fsynced" || lost=1

if [ -n "$lost" ]; then
	echo "RESULT failed on: $bad, $when fsync: LOST, although fsync returned 0"
	exit 1
fi
echo "RESULT failed on: $bad, $when fsync: OK"

--===============3331899694769420024==--
