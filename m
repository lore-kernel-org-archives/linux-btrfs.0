Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119031;
	b=qITC7bzvwmQcU2SiO85Hi5HJvQLSUezIO0V4ycM8B2XNjMfX8uQoV6BEIH/jHKX0cNEM
	 MjMv2A3BsnC29wkrN+86a6YSXRUJo7t4hjXEmuoyDVxqyeKBL6pKu7yFfBlg6fDtZXAeQ
	 2HIi0cLXo6pxM6B7MGVpmgjB9Y92CB8DIkze0LWk4oXs553eb33gyWwq04YrgOOAqSSzY
	 jjs/IXIftsBlnOPBOc2GAfkmMZ0Akcnsn6oSyd/eoD0+2mrpGX9iscJuSvk/+DPZxoQjO
	 /OXRPicOJkSdDs9j3N2Z5xWoSNbABDDAfE8zeOrS6isq06PSRBRITlTX7w1o527qDuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=q3AFwRkknyh8/K/xX9zTO6naIzcFajYHdCuXIylpqoc=;
	b=3BGPANON/a9sSr4MHNmlMimiaF+JwMWiptm5T/FbLenYXVN2iwxPHmfnfymZovbQ0tu0
	 ZeKuYurYWeN82yIlEzT2/SBLqnhz3xXngztBNtLuGJF0RZ5nCEMKi4IxKU9iN8QFItaSx
	 C0DoFMoYX0KfumFEi4uJsEK0KFyDKi8pvIaRu2pGAt9SzPNpQ9dEBIV+XcvtYaAF1Z+XL
	 PF41Ouh1DQwbAxBMTnf6y1WKqq16cH11efg6KP2XDcQxp417Y6fw1sgtlYybXfFb39FZm
	 42xzM7dovLzqxmfUPcDqfHlvnmWktRZSCO6ONuXnhuYuOjqckCgdjbW+IUQCzx/NEKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoYXRvlv;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C84606A337
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C84606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoYXRvlv
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d5bb99907aso1237272a12.3
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119029; x=1798723829; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q3AFwRkknyh8/K/xX9zTO6naIzcFajYHdCuXIylpqoc=;
        b=hoYXRvlvgAakJjIL5RlfMEKVOSuJbJ3Y7+ihI3UC7qQdo/wGiSEbRD9M6VvjlivLLz
         uXsmYLEsSMZMrwXn9ZdqlkqTlIHmZkFa2tMJwxnfYzGGKEcss2DLu4/8Ea42oJqoM3/j
         Wts6XiZHpA6PhyR8xIJoevNwLhIlOrAKlO2Q7yb+DB0T450XPwDrzl873zzmYKlZ0Z0u
         n8iYYt5dDUEAGrqn1TaSHkQPvlF5CKQ61+falTljEpQqYjLS1BUbOhyIBu8d2KjeZZ0b
         t1FcTvAGJzIRlilMPdKSMyCs2/JtiTe//mtuPnqb9Ld3XgeSlAbA7i8UqxugjCy2GOYW
         DwUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119029; x=1798723829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3AFwRkknyh8/K/xX9zTO6naIzcFajYHdCuXIylpqoc=;
        b=gY6Zs0juLyd4kA/njK+datZn6TbJxvqeMBueaZMajtz1x6UwJWAU7mDTMcHrVEMTkm
         pU6w9iMSqSC/vPGRy+P51HnDp2++ZexNr8t1GMqeX+ObTPI4IEaOX0jPxtxVazPMmHj9
         TQvW+rfrhgheX0lO+M+2GG4uwVACB+mh1Jt4t5FxFAriWj9n96Rs1oUtrrPWOc/DNl8O
         Q76alWmY8qMBYil6qQoCXoEDcxj5mMN2xa/X4lwln3kEg6rtMy+hZx6In76O8KikqAD7
         Gox1Wr1BnhuB/Emfyb0aaWvekZ8RWFBEXL61rccxNHB9B7OyfC1CFHkBkruEJfey7Vks
         6joQ==
X-Gm-Message-State: AB4q+uGanMdRC0V2fz3huJSvfGYIivf5pqDPdUbPnKlXnWrC/RnESl2m
	cJEm0Bkn/0y+NpDxYnWH7UpgU1rqRsWJAvb/6x3IlcN6pu/JC/pHLgld
X-Gm-Gg: AZFdTZe4AG3G9PBb58G0kwkDPIQB4H6HNq1OJ/Tz6GhwusTlmVGXB/4BzmSQ20e5WKv
	4Zledx2eSlMZ0sN3oJiF0tMkWah/+6O9fqfL8q8Tesh+fjM1khD9h7QV6CFagg1EoKuOZcxSoYt
	xahRI+LYyCAOYlYsTbEvDoS+rjzhceG5pMkh2i+jQqyOuJzTMJkSnecYemHhX4UMH5TFVsn4j6B
	mcimu/g3H2zY42Wa6ETqYgkCJ8ERgxJ3CreTfhLOfDFR/LIZbsMFCkif/i3SZErh3A0RwI031pa
	pb4mWS5s0qsajh4snft/4gJHldww70uTo8EwzLYyXMjsKpLoru9Sihn1A+W8/85/Cfa2+IKHVVV
	NFEHw0Ro8m+9E6aFyNZzjc8u40tbG69zgNC0Pq5bP2tCzjD1gwckEfwM5lhLieWObAmiBOeml0p
	lIIcL11nj2sAfVa92DrncIKhFn3yjlIVXG4HtJhl71XXW6kXTQNN+OEuGtFOot60fukxQvztROd
	kUT8fzlt9bWKTXpmyk7CdcmItgDnc6av/38A1d3fELnRkt8Sbdj+74vFlwDPZOSvgBSrQIeJOqX
	688vCeDt7GfqShptiZ4IaOwyeqFqz8mtoOmFKG/Jg0dLAtBMc1BnbegwpmM=
X-Received: by 2002:a05:6402:1d4e:b0:6d1:4fda:be9e with SMTP id 4fb4d7f45d1cf-6d3005594ccmr4976062a12.37.1798119028952;
        Thu, 24 Dec 2026 05:30:28 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm3497069a12.32.2026.12.24.05.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:30:26 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:30:19 +0100
Subject: [PATCH 1/6] common/btrfs: add helpers for RAID5/6 device replace
 tests
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-btrfs-raid56-replace-tests-v1-1-297c2ded347d@gmail.com>
References: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-tests-v1-0-297c2ded347d@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, Zorro Lang <zlang@kernel.org>, 
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>, 
 Christoph Berliner <caberliner@gmail.com>, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119022; l=4624;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=zGRnuhcZNckUCU5EhGiXsa7INgkbfdznLHxkA74dFpQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QENVDDpkbY8as9Sfs6/iTeqUOaPFIy+kQqGopujFmuz/I1L2ynLWhLABH+mcOYSV+RogodUqNTP
 QQiXlbIcTZww=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

Add helpers to find the RAID5/6 data chunks of a device, to fill the first
data chunk, to wait until a replace has passed an offset, and to read all
files again with some devices missing.

They are used by the next patches. The files are read with devices missing
because a scrub would repair wrong P/Q and hide the problem.

Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 common/btrfs | 97 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/common/btrfs b/common/btrfs
index 0bbcb8307615..0f28e1ca60bc 100644
--- a/common/btrfs
+++ b/common/btrfs
@@ -578,6 +578,88 @@ _btrfs_rescan_devices()
 	$BTRFS_UTIL_PROG device scan &> /dev/null
 }
 
+# Unmount $SCRATCH_MNT, and read all files again with devices missing.
+# $1: a file from "md5sum $SCRATCH_MNT/...", $2: name for the messages,
+# $3...: each a set of devids, all missing at the same time.
+# There is no scrub, as it would repair wrong P/Q and hide the problem.
+_btrfs_check_files_degraded()
+{
+	local md5=$1
+	local what="$2"
+	local fsid=$(_btrfs_get_fsid $SCRATCH_MNT)
+	local missing id dev opts first bad
+	local -a devs	# the index is the devid
+
+	shift 2
+	while read -r id dev; do
+		devs[$id]=$dev
+	done < <($BTRFS_UTIL_PROG filesystem show $SCRATCH_MNT | \
+		$AWK_PROG '$1 == "devid" { print $2, $NF }')
+	_scratch_unmount
+
+	for missing in "$@"; do
+		opts="degraded,ro"
+		first=
+		for id in ${!devs[@]}; do
+			[[ " $missing " == *" $id "* ]] && continue
+			opts+=",device=${devs[$id]}"
+			first=${first:-${devs[$id]}}
+		done
+		# udev can register the devices again after the unmount.
+		$UDEV_SETTLE_PROG > /dev/null 2>&1
+		_btrfs_forget_or_module_reload
+		_mount -o $opts $first $SCRATCH_MNT || \
+			_fail "$what: mount without devid $missing failed"
+		for id in $missing; do
+			[ "$(cat /sys/fs/btrfs/$fsid/devinfo/$id/missing)" == 1 ] || \
+				_fail "devid $id is not missing"
+		done
+		echo "=== $what, without devid $missing ===" >> $seqres.full
+		if ! md5sum -c --quiet $md5 >> $seqres.full 2>&1; then
+			echo "$what: wrong data without devid $missing"
+			bad=1
+		fi
+		_scratch_unmount
+	done
+	_btrfs_rescan_devices
+	# Stop here, a _notrun later in the test would hide the wrong data.
+	[ -z "$bad" ] || _fail "$what: P/Q do not match the data"
+}
+
+# Preallocate files $SCRATCH_MNT/pad* until devid 2 has a second RAID5/6 data
+# chunk. Print its physical offset. New data goes to it until the pads are removed.
+_btrfs_fill_first_data_chunk()
+{
+	local i physical
+
+	for ((i = 0; i < 100; i++)); do
+		$XFS_IO_PROG -f -c "falloc 0 32M" $SCRATCH_MNT/pad$i || return 1
+		_scratch_sync
+		read -r physical _ < <(_btrfs_get_raid56_data_chunks 2 | sed -n 2p)
+		[ -z "$physical" ] || break
+	done
+	echo $physical
+}
+
+# Wait until a replace of $SCRATCH_MNT has copied all below a physical offset.
+# $1: pid of "btrfs replace start -B", $2: the offset, $3: size of the device in
+# the filesystem. Returns 1 if the replace ended first.
+_btrfs_wait_replace_offset()
+{
+	local pid=$1
+	# The status is in steps of 0.1% of the device.
+	local want=$(($2 / ($3 / 1000)))
+	local done
+
+	while kill -0 $pid 2> /dev/null; do
+		done=$($BTRFS_UTIL_PROG replace status -1 $SCRATCH_MNT | \
+			sed -n 's/^\([0-9]*\)\.\([0-9]\)% done.*/\1\2/p')
+		[ -n "$done" ] && [ $((10#$done)) -ge $want ] && return 0
+		sleep 0.1
+	done
+	return 1
+}
+
 _scratch_btrfs_is_zoned()
 {
 	[ `_zone_type ${SCRATCH_DEV}` != "none" ] && return 0
@@ -729,6 +811,21 @@ _btrfs_get_physical()
 		$AWK_PROG "(\$1 ~ /mirror/ && \$2 ~ /$stripe/) { print \$6 }"
 }
 
+# Print the RAID5/6 data chunks of $SCRATCH_DEV on devid $1, in the order of the
+# device: physical offset, length on the device, logical offset.
+_btrfs_get_raid56_data_chunks()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk $SCRATCH_DEV | \
+		$AWK_PROG -v devid=$1 '
+		$3 == "key" { logical = $6 + 0; parity = 0 }
+		$1 == "length" && /type DATA\|RAID5/ { len = $2; parity = 1 }
+		$1 == "length" && /type DATA\|RAID6/ { len = $2; parity = 2 }
+		$1 == "num_stripes" { ndata = $2 - parity }
+		parity && $1 == "stripe" && $4 == devid {
+			printf "%.0f %.0f %.0f\n", $6, len / ndata, logical
+		}' | sort -n
+}
+
 # Read from a specific stripe to test read recovery that corrupted a specific
 # stripe.  Btrfs uses the PID to select the mirror, so keep reading until the
 # xfs_io process that performed the read was executed with a PID that ends up

-- 
2.53.0

