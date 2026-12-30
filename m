Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594301;
	b=ce0GsUbfzmT6xfaezRV/vAtVr4+06Fqs5kuGOYREYf7K5t1reDO2HbyVXTCm4KL276r/
	 CS3vjT7IzZVL8MDBGCylgpEwwI7v5keTj928xqZ/pXbUMqw/DYpaL0Yl5OHu3XC2HhPEW
	 p/8a4Hyb6tbpeU7YKh5RVFwdpPM2I4mk7JU7/B4WbjrccxFETJuT92SJUsK+tFJ/9GPjD
	 TosqcByBMLBjFFLGoHLdJvFwYpJHZpWk2tshLGd8vwOMfdLzzqcHMIgtSC9457OnbzjeP
	 wQCACKI+yfdiZYdSIfAUAua9zD7TjVwwgEiQ20XaLdX5u6iiKjYk4/r+5fBHpDNuiTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=feiqtcgY708yBtsGI3HLLNi4vMcB9Wetxn1f4aQwCRQ=;
	b=E2ajlxsfaLgJCDgLZuSNgLoDPGJ5oOSoTp58IwBHfbbZ7xLjuxLv7yHFnG5U7pyJXDgw
	 n4kwL2o7NxcfnqewRXsGNb6q/gmMWe/OraE4tHuwuXkwwY8cagrW9TOgjjUE3TyyL482n
	 SfUc3+hj2fcNOaqSQF/m+KbY1rPxduEwlFagsC56yGgaaOxfymS1GqllrQE5XVsAL5VsM
	 fhqMgNEpb2Z6oLRRYriqHKOOA6CAGU50sRLL9doYH5DO4uxjAPKrEZmELkeCraCWEOomF
	 sG2DA3CHwQ4FCV/p2erNhjOCQLEoVnhdPMPXWXtnVYyv07YKL6f6XYrXPaAJzHG5TQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkcvPPRh;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72F1606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 01:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GkcvPPRh
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1d46385cc95so4062921c88.0
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 17:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798594300; x=1799199100; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:sender
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=feiqtcgY708yBtsGI3HLLNi4vMcB9Wetxn1f4aQwCRQ=;
        b=GkcvPPRhya/eZpRT2kcN3BAZ1qH/PAdCHCtDlAuZJFHfnrbZaVqiU2rhOZxPfmhQXY
         dyV22tmQTYhjozbXWlQoRQjmjxlgWY1oJYIvrDi4O6ChxzwmW+titWyzfhcDGPJrYStL
         g+RtoGpmWRlyi1dnYAEQDYuZ2u6RRRpGBbHW4hsEkc4ZkDU1O1HtVzkBJGjSiVji4S2I
         1IWC2D7HHlz7YpRVWs+EXPW4whpro7/ub4lPBWKzdiq+mGv31tB3Jdnykr6LEFQxBFSp
         R4GjK9Cl+/mta9LM7XN4xSgxJ3wZ4jFAs5BFvBPanaqfmZjjiNIpupJEv+X2cel06d09
         Nx6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798594300; x=1799199100;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:sender
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=feiqtcgY708yBtsGI3HLLNi4vMcB9Wetxn1f4aQwCRQ=;
        b=zLX6r6jO5BhboRj46x5QSqTbAcPgkkyB0FXH/ioU2Hdak6TDy/lpFY05LaZ0XxCoKM
         t812kNTY37f9ppVNtcTQQXQXPDNsAHQbst0rF4IKV1Mb/iE4OQPVVf9i9gCshIrlSBeR
         tQIaRLyxdKsR9SM6oLweZ7lx75rZBBDhScqg8CqmK5GGxYZsIH2reD3kB+w4j1uanr2T
         VhyD2jkhbE93M5hrzG6iQFKjahqYW2gNyqcuJ/b86S4k9xD+ZzJ57yfY3UntMQYEj+N3
         /tWiQkusszMMcVw3r47siKx+Yj5VtC6N0AH8Jqgb9PL5c9YPNqMnp6RPUKqx3hXoO3Y2
         sbFg==
X-Gm-Message-State: AB4q+uE80QxoDRk0NDfDteeWoHjQD5PbJh5Vl0n/U45SPPFt+umzeKwd
	w8JPIRfIZ8EcU+gmXqPXMnHgzclPZ8vDpQB9KhulCsv3Et49pT57RCKb
X-Gm-Gg: AZFdTZc570wphZ2f7ESy+FlnZjoBymP4Iw4FwnE/rwtblouHi5LX9L350nPug4O1vLy
	aiP/91yirv6lKWBdgAiGUtqz9u6YbBIQllPr7nBvSbFC42FDw7+hmkGudjcKSqipo5YE+KVIfcf
	SdNOu8qH+LR2UvmhaZK/hz9iReon5//dm6T9yUxGuytJu5O0EDGupoKJBW7xJrkIQpfBQk/qnZM
	ovC33R4Way1lMJMum8KuJQMhyP2jjtjeuSDZu4nw7E44Lm4YPjS0/n/FK7JIONMtcm9L9ZA7vZV
	w0MTtSUEe3plgFUx7Hrp27nkDDkNse5ns6n9XKmHKzCv5az4gzqPiA1y3n0smUro4/FEF5HZwpd
	5Dy/YhEm1/gPFjggbDkgAS6jI4ANSl1l9Hp7gT3gz3Lv0+ZTZd8QZxb1KBI0x0RelRHWyT8L6M/
	8743XoSjXuNmleIFhw361hr0cOnrxzlmK8eh5E+Ob88vTEwERMr81OQE/vaVhYYQKLF/jK+Pq6p
	PSCtLXBBi5AmitAOfNLivZyqRy9jwietWeZFbzDO8rrFHBag6aeYPiwx6YRGhCyWknQOVvNo9gM
	fsYpLf7CwCWak6T8iu5KCaclyzrmq4/ADXuPntfOTgMy1j0MhPRT9GYh0a31TWyFW0+XGos0DXL
	sH2OCLE23tzdcW7vj0g==
X-Received: by 2002:a05:7022:b147:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c9b96cc5e1mr20989623c88.29.1798594299527;
        Tue, 29 Dec 2026 17:31:39 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm84567007c88.4.2026.12.29.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:31:38 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Mark Harmstone <mark@harmstone.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Li Chen <me@linux.beauty>
Subject: btrfs: remap-tree: scrub and replace skip relocated data
Date: Tue, 29 Dec 2026 22:31:34 -0300
Message-ID: <179859429473.1198767.10947755940651445995@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============5116575114449780645=="

--===============5116575114449780645==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi,

on a filesystem with remap-tree, scrub and device replace do not see
data that a balance has moved, and on raid5 a read that needs a repair
hits an assertion. I know the feature is experimental, but I did not
find these mentioned on the list.

Tested on for-next (791134590b01) and 7.4-rc5.

1. Scrub, raid1. After writing a test file and running a full data
balance I overwrote 64K of it on one device. Scrub reports no errors
and the damage is still there afterwards:

                  data_bytes_scrubbed  corrected_errors
  remap-tree      0                    0
  no remap-tree   16908288             16

2. Replace, raid1. After writing a test file and running a full data
balance I replaced devid 2. Replace succeeds, but the new device does
not have the file's data. There is only one good copy until reads happen
to repair the other one.

Both find the data through the extent tree, by the address in the block
group. Relocated extents keep their old address there, so nothing is
found in the new block group. As far as I can see scrub.c would have to
go through the remap backrefs and look up the checksums at the old
address.

3. Read repair, raid5. After a full data balance I overwrote 64K of the
file on one device and read it (kernel with CONFIG_BTRFS_ASSERT):

  assertion failed: (orig_logical >= full_stripe_start && ...
  kernel BUG at fs/btrfs/raid56.c:1751!
  Workqueue: btrfs-endio simple_end_io_work
   raid56_parity_recover+0x15f/0xa60
   btrfs_submit_bbio+0x86d/0x2680
   simple_end_io_work+0x7f4/0x1530

rbio_add_bio() compares bi_sector of the bio, which is still the old
address, with full_stripe_logical, which is the new one. Li Chen's RFC
"btrfs: use the mapped profile and run length for remapped I/O" fixes a
similar problem in map_raid56_repair_block(), but does not touch this
check. I have not tested that series.

The attached script reproduces all three every time: scrub and replace
in 5 of 5 runs on both kernels, raid5 in 3 of 3 on for-next and once on
7.4-rc5. The same steps without remap-tree are fine.

  remap-repro.sh scrub remap
  remap-repro.sh replace remap
  remap-repro.sh raid5 remap     (use a VM)

It needs btrfs-progs built with --enable-experimental and only uses loop
devices.

I do not have fixes for these. There is a related problem in
copy_remapped_data(): it does not verify checksums, so a balance can copy
a damaged mirror over the good one ("remap-repro.sh copy remap"). I have
a patch for that one, but have not sent it yet.

Is somebody already working on scrub support?

The tests, the script and this mail were prepared with the help of an AI
assistant (Claude).

--===============5116575114449780645==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="remap-repro.sh"
MIME-Version: 1.0

#!/bin/bash
# Four problems with data moved by a balance on a filesystem with remap-tree.
#
# usage: remap-repro.sh <copy | scrub | replace | raid5> <remap | plain>
#
#   copy     one mirror is damaged, then a balance runs. The balance must not
#            copy the damaged blocks. It is done twice, with an even and an odd
#            pid, because the pid selects the mirror that is read.
#   scrub    a balance runs, then one mirror of the moved data is damaged.
#            Scrub must find and repair it.
#   replace  a balance runs, then one device is replaced. The new device must
#            hold the moved data.
#   raid5    a balance runs, then one block of the moved data is damaged and
#            the file is read. It must be rebuilt from parity. On a kernel with
#            CONFIG_BTRFS_ASSERT the problem is a BUG in raid56.c: use a VM.
#   plain    is the control: the same steps without remap-tree.
#
# Exit: 0 as expected, 1 problem seen, 2 the test did not work.
#
# Needs root, a kernel with CONFIG_BTRFS_EXPERIMENTAL and btrfs-progs built
# with --enable-experimental. Uses sparse 2G files on loop devices in a new
# temporary directory and touches no other disk.

set -u -o pipefail
export LC_ALL=C

die() { echo "setup error: $*"; exit 2; }

test=${1:-}
mode=${2:-}
[[ $test =~ ^(copy|scrub|replace|raid5)$ ]] || die "first argument: copy, scrub, replace or raid5"
[[ $mode =~ ^(remap|plain)$ ]] || die "second argument: remap or plain"
[ "$(id -u)" = 0 ] || die "must be root"
for c in mkfs.btrfs btrfs losetup findmnt sha256sum grep dd perl; do
	command -v $c >/dev/null || die "$c not found"
done

features=block-group-tree,no-holes,free-space-tree
[ $mode = remap ] && features=$features,remap-tree

tmp=$(mktemp -d) || die mktemp
mnt=$tmp/mnt
loops=("" "" "" "")
mounted=

cleanup() {
	if [ -n "$mounted" ] && ! umount "$mnt"; then
		echo "cannot unmount $mnt, leaving everything in place"
		return
	fi
	for i in 1 2 3; do
		[ -z "${loops[$i]}" ] || losetup -d "${loops[$i]}"
		rm -f "$tmp/img$i"
	done
	rm -f "$tmp/ref" "$tmp/log"
	[ ! -d "$mnt" ] || rmdir "$mnt"
	rmdir "$tmp"
}
trap cleanup EXIT
mkdir "$mnt" || die mkdir

do_mount() { mount -o nodiscard "${loops[1]}" "$mnt" || die mount; mounted=1; }
do_umount() { umount "$mnt" || die umount; mounted=; }

# byte offsets on device $1 of all good copies of the marked 64K
copies() {
	sync
	perl -e 'use strict; my ($img, $ref) = @ARGV; my ($r, $b, $c, $n);
		open(R, "<:raw", $ref) or die; read(R, $r, 65536) == 65536 or die;
		open(F, "<:raw", $img) or die; my $p = 0; my $m = substr($r, 0, 24);
		while ($n = sysread(F, $b, 1 << 20)) {
			for (my $i = index($b, $m); $i >= 0; $i = index($b, $m, $i + 1)) {
				next if ($p + $i) % 4096;
				open(G, "<:raw", $img) or die; seek(G, $p + $i, 0) or die;
				defined(read(G, $c, 65536)) or die;
				print $p + $i, "\n" if $c eq $r;
			}
			$p += $n;
		}
		defined($n) or die "read: $!"; $p == -s $img or die "short read"' \
		"$tmp/img$1" "$tmp/ref" || die "search failed"
}

# overwrite the 64K that start at byte $2 of device $1
damage() {
	dd if=/dev/zero of="${loops[$1]}" bs=4096 seek=$(($2 / 4096)) count=16 \
		oflag=direct conv=notrunc status=none || die dd
	local left
	left=$(copies "$1") || die search
	! grep -qx "$2" <<<"$left" || die "the damage did not reach the disk"
}

file_ok() {
	echo 3 >/proc/sys/vm/drop_caches || die drop_caches
	[ "$(sha256sum <"$mnt/f" 2>/dev/null)" = "$want" ]
}

# run a full data balance from a process whose pid is even (0) or odd (1)
balance() {
	local rc=99

	while [ $rc = 99 ]; do
		sh -c "[ \$((\$\$ % 2)) = $1 ] || exit 99
			exec btrfs balance start --full-balance -d $mnt" >/dev/null
		rc=$?
	done
	[ $rc = 0 ] || die "balance failed: $rc"
	btrfs filesystem sync "$mnt" || die sync
}

make_fs() {
	for i in 1 2 3; do
		[ -z "${loops[$i]}" ] || losetup -d "${loops[$i]}" || die losetup
		loops[$i]=
		rm -f "$tmp/img$i"
		truncate -s 2G "$tmp/img$i" || die truncate
		loops[$i]=$(losetup -f --show "$tmp/img$i") || die losetup
	done
	local data=raid1 devs=("${loops[1]}" "${loops[2]}")
	[ $test != raid5 ] || { data=raid5; devs+=("${loops[3]}"); }
	mkfs.btrfs -q -f -O $features -d $data -m raid1 "${devs[@]}" || die mkfs
	do_mount
	policy=$(cat /sys/fs/btrfs/$(findmnt -no UUID "$mnt")/read_policy)
	[[ $policy == *"[pid]"* ]] || die "read policy is not pid: $policy"
	{
		printf THIS-IS-THE-MARKED-BLOCK
		head -c $((65536 - 24)) /dev/urandom
	} >"$tmp/ref" || die write
	{
		head -c 4M /dev/urandom
		cat "$tmp/ref"
		head -c 4M /dev/urandom
	} >"$mnt/f" || die write
	btrfs filesystem sync "$mnt" || die sync
	want=$(sha256sum <"$mnt/f") && [ -n "$want" ] || die sha256sum
}

bad=0
case $test in
copy)
	for parity in 0 1; do
		make_fs
		do_umount
		at=$(copies 1)
		[ "$(echo "$at" | wc -w)" = 1 ] || die "expected one copy: $at"
		damage 1 "$at"
		do_mount
		balance $parity
		if file_ok; then
			echo "pid parity $parity: file intact"
		else
			echo "pid parity $parity: FILE DAMAGED BY BALANCE"
			bad=1
		fi
		do_umount
	done
	;;
scrub)
	make_fs
	old=$(copies 1) && [ -n "$old" ] || die "no copy found"
	balance 0
	do_umount
	new=$(copies 1 | grep -vx "$old")
	[ "$(echo "$new" | wc -w)" = 1 ] || die "expected one moved copy: $new"
	damage 1 "$new"
	do_mount
	btrfs scrub start -B -R "$mnt" >"$tmp/log" 2>&1
	rc=$?			# 3: there were errors that could not be corrected
	[ $rc = 0 ] || [ $rc = 3 ] || die "scrub failed: $rc"
	grep -q 'Status:.*finished' "$tmp/log" || die "scrub did not finish"
	grep -E 'data_bytes_scrubbed|csum_errors|corrected_errors' "$tmp/log"
	do_umount
	now=$(copies 1) || die search
	if grep -qx "$new" <<<"$now"; then
		echo "scrub repaired the damaged copy"
	else
		echo "THE DAMAGED COPY IS STILL THERE AFTER SCRUB"
		bad=1
	fi
	;;
replace)
	make_fs
	old=$(copies 1) && [ -n "$old" ] || die "no copy found"
	balance 0
	btrfs replace start -B -f 2 "${loops[3]}" "$mnt" >/dev/null || die replace
	do_umount		# nothing has read the file since
	copies 1 | grep -qvx "$old" || die "device 1 lacks the moved data"
	now=$(copies 3) || die search
	if [ -n "$now" ]; then
		echo "the new device holds the marked block"
	else
		echo "THE NEW DEVICE DOES NOT HOLD THE MARKED BLOCK"
		bad=1
	fi
	;;
raid5)
	make_fs
	do_umount
	for d in 1 2 3; do old[d]=$(copies $d) || die search; done
	do_mount
	balance 0
	do_umount
	dev=
	for d in 1 2 3; do
		new=$(copies $d) || die search
		new=$(grep -vxF "${old[d]:-none}" <<<"$new" | head -1)
		[ -z "$new" ] || { dev=$d; break; }
	done
	[ -n "$dev" ] || die "moved copy not found"
	damage $dev "$new"
	do_mount
	echo "reading the file"
	if file_ok; then
		echo "file intact"
	else
		echo "FILE CANNOT BE READ"
		bad=1
	fi
	do_umount
	;;
esac
echo "RESULT $test $mode: $([ $bad = 0 ] && echo ok || echo PROBLEM)"
exit $bad

--===============5116575114449780645==--
