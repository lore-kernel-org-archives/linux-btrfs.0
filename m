Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593271;
	b=B+fMX6p7sQHSquXrvm6sx83+Mx05ZO894lk8gUJBJqjV2hTXlOZUWLkFtyHJMJLs4Ju+
	 itQXSpKmDzU5zs6zb+ylmB3MeyHiMrjbsvbEcJ3YgPhQp2tyjU6nhMoGvPaDcn7CH1n/H
	 nmaPNOY5FhZCgh8+8ZOdxwLSQyUupFUmstJmVOnfI3nlz84KyT1IPJsAbixt5ZsjYZXac
	 4qtnlsgkZcQgS95aQxP/FvVoH5UbIO8mUB2ugB0aJ1xIcH7qTcwsreACuGZxxfpoqWH+B
	 9ZgSpHPxBtUSMUelNJqk2oV4sKtSb0OqSunz30RCTqJMuSercpD5JBVb7iZgblPJsJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=qqzVJBne5B9Nn/RWdpqpg9KyOHL4K8Bo1gAYEDXfgpc=;
	b=d7+FZnyIG9qWyePhu2ds7+HhGa82vKlr3wC7JmGBiym6B6mRKUzcfdCu9CeDYW0RebLs
	 6vQ0nPBMkWkqDylBWd/yPzJPlYsFloWzF49kD7SgoILarqmu6wnLOnIrykEQrZi3IZUct
	 HP1etNVJ2zNMGguBdYx9ZnYbtImyCfOWPyBjmydg6foZJALRBi4cVW8yThRrEyVhzT64/
	 zoGkm1WX8cl4reErhyHUxXL7d+KqWPdf4Gc7smRhnIaaVbHDnu32A+3JW3TurKQy25jDN
	 fUU2wrUfW3sU1PQCKJhxuCnBkydMLR0TnS2/wlBWdGZkKWeq4aO97Qo5bceWe3ykxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGBkOT3+;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4FF606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 01:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGBkOT3+
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso1936486eec.0
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 17:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798593270; x=1799198070; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qqzVJBne5B9Nn/RWdpqpg9KyOHL4K8Bo1gAYEDXfgpc=;
        b=uGBkOT3+IgJFap+k6S9l3qaoI+vHJwj7habF3bA442k0TCQNcfW4hvBNo2VvVNIsRw
         qE43IjQJKYJdsE99xYXczgFyXEWn6v4EhfQiRhlqaSMx3XmqxQOy4K39gyRIOhBLeKHG
         tiEYSbwbWRTwVaS8uoFdHChWWY/5zEOJneWpNKtHHNiW2tpiZfKiyll5hjpzSpiBrzi8
         SEkyaGMirYRD0I+X+XTv3/lYgDmyr4E2zLc6AjyEjGlfKwgVz8ZnPaTOnSFEBVD5HQob
         zA2HnpQxbIsdWXOcslUEcN830yaFrtLks+/feYjFGo5INNsEwKZBDudaAtkgsvhcTHTZ
         s9Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593270; x=1799198070;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qqzVJBne5B9Nn/RWdpqpg9KyOHL4K8Bo1gAYEDXfgpc=;
        b=tE6PVKe9XHAJ9+MW6LkgRrYK5K4qRSbN8IiKmhaRb0otUXaa2wkPRgZLTxOMdSmGOL
         bLrCj3iCzhKNSCzhQQz4zMUzk7XjZPphebEvXfjXHWAbhfWUEmBLY13CQMAPN56K9HQZ
         cmadhmCmzqk2uiAxKsRHH3j9hSNObSfRoL5A+5FeHGB+XLpTPdHlFiHeqxoZFurWX0bo
         qsprtY7GleVw4SrtRLwhAJycxLEnWQWqBAhWn7Wr+N9O+7r7QTi2M7kWdqEAWQ+OdM6S
         b2tbPyzyvdyUYZx89o+3yU1EnYGbFwyzYrnabtc89QgxuMSRDzxKctUo3KVNecp2Byop
         TvKQ==
X-Forwarded-Encrypted: i=1; AL+hErEOo8bwuvoU6MmQxt4BIUgkXgXFskoAKYFD4i6UmSGKnUxMoUk7Br1UF0VkeN1zgBNnWdiqKik5/wtv+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGI9ckzJ1wfG2hclHrl14ARqaUD3NxsC3kLk7pvRGSSenFYlw9d
	ZSPMVKZl+/W+QHJwUYKdRpYN+diLzUTQLdPB/M6KVWmWg2nXvKDCO+/3
X-Gm-Gg: AZFdTZdPiXmksLzTQOH1saFiYF+bcmsezdPO+e/fOCqbevDFTHIRj5TEqSP/gh4u7T4
	G3nhuMx8F13RVqqCjrWu57SdT7T4+dt1F70zoJnR4sSm6INjU4HpGr0R2Yzj7OFc7Hm/IolYxRk
	OPlOKBl+Wec2Hy9i0cxHMbaZ+rmomEitTX1FR81QjSiBceCWJTwYYjIjd5T1QGFf/mQwmnTOR3P
	gJ1fv/kpd3LBcE1CcCtfiyTNKBgeAfBZhIh2FtnPEYS83QAXGkLGIUNTIxw8TpgPJLYcfvNMqtX
	BdUtvUXTeutCpWm66i7M53KjPwD9aVhbT5k1sH1u5tqdtmon/5ojfPKjxgsGPrMKoM+rNvAooxn
	/IitJ+RwRCb9QRlddoL6EkMr3KOlDf68VRZx9SpOmccv2uy5VZb+7lbxe8R2l8chx0GGU+WHiM1
	p5WWIpaevAVuTSJf5LnH8nauVGrpbIR/LnCbtTG/omQx+O7YeCa76qjHowQvwvx5vWxYbtiSGMy
	a2KGqiFX74iJZKWUNrLx/7xgKo5AkCrKd5Xx/IBOLzvITOLoNPQrRfdBS/qYx5Ln9NOWGKu5rPU
	iCXyXCa5I0TOIQTmR5zDB3aiGUp0YYu/qT/qtNxZ35Sc85JXVI2jQgZhpXPKSahZ1VxOvQvyi8a
	1LdijLSAm7Z5fnT/drw==
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr35779055eec.5.1798593269795;
        Tue, 29 Dec 2026 17:14:29 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm54467661eec.2.2026.12.29.17.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:14:29 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Zhang Boyang <zhangboyang.id@gmail.com>, Christoph Berliner <caberliner@gmail.com>, Finn-Rasmus Lempert <lempert.fismus@web.de>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed superblock update
Date: Tue, 29 Dec 2026 22:14:16 -0300
Message-ID: <179859325659.1123270.9213423359690240468@gmail.com>
In-Reply-To: <20261229125517.90320-1-mc@raidlab.org>
References: <20261229125517.90320-1-mc@raidlab.org>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============5991304397967662996=="

--===============5991304397967662996==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Miroslav,

Thanks for the Cc. I tested v2 on top of 754436863abe in VMs with KASAN
and lockdep enabled. Three devices, data and metadata raid1c3, 5 runs per
case. The crash is simulated: all devices are cut off after fsync returns.
Runs that lost fsynced data:

                                             base   v2
  superblock write fails on devid 1          5/5    0/5
    same, after an earlier good fsync        5/5    0/5
  superblock write fails on devid 1 and 2    5/5    0/5
    same, after an earlier good fsync        5/5    0/5
  devid 1 disappears while mounted           5/5    0/5
    same, 3 fsyncs after that                5/5    0/5
  devid 1 and 2 disappear while mounted      5/5    0/5
  devid 1 missing on degraded mount          5/5    0/5
    same, 3 fsyncs after that                5/5    0/5
  devid 1 and 2 missing on degraded mount    5/5    0/5

Control cases passed on both kernels: no failure, only devid 3 failing or
disappearing, and devid 1 (or 1 and 2) working again for a second fsync
before the crash.

I also checked the superblocks. After a failed write or with a missing
device, the good devices have a newer generation than the stale ones.
With 3 fsyncs and a missing device, the third fsync uses the log again.

Your two reproducers print "old" on base and "new" on v2 (5/5 runs each).
I saw no kernel warnings with v2.

The script I sent in the June thread stops with "setup error" on v2
because it did not expect a commit. The attached version accepts that
too. It only covers failed writes, not missing devices.

I did not run fstests or measure performance.

Tested-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>

The tests, script and this mail were prepared with help from an AI
assistant (Claude).

Ciro

--===============5991304397967662996==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="super-fsync-repro.sh"
MIME-Version: 1.0

#!/bin/bash
# Fsynced data lost after a crash if one device misses a superblock write.
#
# usage: super-fsync-repro.sh <1 | 3 | 1,2 | none> [first|second|healed]
#
# The first argument lists the devids whose primary superblock write fails.
#   first   the write fails in the first fsync after a commit (default), so
#           the device has no log root
#   second  one fsync succeeds on all devices and the write fails in the next
#           one, so the device has the log root of the earlier fsync
#   healed  the write fails in one fsync, the device works again, and another
#           fsync succeeds on all devices
#
# A kernel can keep the promise of fsync with a tree log or with a transaction
# commit. The script accepts both and prints which one it found.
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
[[ $when =~ ^(first|second|healed)$ ]] || die "second argument: first, second or healed"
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
[ $when != healed ] || new_file healed 64K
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
[ $rc = 0 ] || die "fsync failed, so nothing was promised"
healed=
if [ $when = healed ]; then
	for i in $bad_ids; do switch_dm $i ok; done
	overwrite healed
	xfs_io -c fsync "$mnt/healed" || die "fsync after healing"
	healed=$(sum healed) || die "reading healed"
fi
for i in 1 2 3; do switch_dm $i dead; done	# the crash

umount "$mnt" || die "umount after the crash"
mounted=
for i in 1 2 3; do remove_dm $i; done
for i in 1 2 3; do create_dm $i; done

# Make sure that the superblocks are in the state this test is about.
how=
for i in 1 2 3; do
	read_super $i
	echo "devid $i: generation $gen log_root $root log_root_transid $transid"
	if [[ " $bad_ids " == *" $i "* ]] && [ $when != healed ]; then
		[ $gen = $start_gen ] && [ $root = $old_root ] ||
			die "devid $i did not miss the write"
	elif [ $gen = $start_gen ]; then
		[ $root != 0 ] && [ $root != $old_root ] || die "devid $i has no new log root"
		how+=" log"
	else
		[ $gen -gt $start_gen ] || die "devid $i went back in time"
		how+=" commit"
	fi
done
echo "devices with the new superblock have:$how"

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
[ -z "$healed" ] || check healed "$healed" || lost=1

if [ -n "$lost" ]; then
	echo "RESULT failed on: $bad, $when fsync: LOST, although fsync returned 0"
	exit 1
fi
echo "RESULT failed on: $bad, $when fsync: OK"

--===============5991304397967662996==--
