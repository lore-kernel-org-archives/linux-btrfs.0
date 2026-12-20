Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790333;
	b=IxEWLgj+2dt5JGenoZI6qnjypiBfM/SXES9Vd1WfrNd/oyNcIePfcevJZPoTfbP1JyNX
	 wqDiY8u/qSxpU718MjkjShLE2GJFd5DF2otZlcUpBDbXA4sm+XZNeajJnWxi3wPNnA87F
	 qxm4ki1ht74Q+2c2wV9qXuVhWWxYxB2v8PzJshUn+d88fl2FuZEJNc3gJERyF4lajEWQD
	 oJ7m7Nh2sMwHuLCCWM1Dkjk+DrTRzg0/fa4fhyA31vfQ4gX+uVlLbnJAkoAZMuo+5iVid
	 Om06W5cvBhGK4MMHnEhGwnzd7g16irBV/eRhkEPyO89anrYlamyaMhYoSkFUq4TciYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P29GUFGLzGf0qHTfmtDTSKJuCDS6uiRjQsxYqjcfUqk=;
	b=1jq6owTzfpzdQXy0sLLYfoICz5ts+PyTo7UFdsJjSTJ+KFyPZOAZUQbihwsbZ1vFwucM
	 qdq0apLjeuz5SRSPWXEeIlpUnfmXb3eVL0Oy7autam+d5ktarqZDjIN+vWmza6ivNBN6f
	 x+j6EtmMWx+FyO1zH10RJmtB5CUumF7N4c9FqUfEP4Ncmtb1hxBTySCHZBKHYz0OiqnnO
	 UFnMkcgFx5Gos5sXZ/0ADCNgcyY8qRxAfPVdbpkHou65BAEz5tvVoub4m3bUnGXmBrWhV
	 7qcoY7JiC+85ApEDczhvJziejzE9FKQ++mjKtTTB7wwvFh5nSTRQPOxUS3SZCeEhfmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4xLOLcZ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADB8606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 18:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4xLOLcZ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1484887f8f.1
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 10:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790331; x=1798395131; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P29GUFGLzGf0qHTfmtDTSKJuCDS6uiRjQsxYqjcfUqk=;
        b=H4xLOLcZ9XCxwLIOjzN6VkMA68K6lu/D1BETlCLs1o/f4xgw2n1ZczCiD0IqM0Gdhc
         9TURCtFjyBDIb0xajhcUuxc31bTRiRK6F/CjmbZZPWhRod23NKgSTH4eRJfqCbn3ceOw
         tsweYTkQpgUddDYIxSmxrnGE/FWrd3gImO5frw2hwbbQ19laYxKDfSeaJ/B0hnD1GSVB
         2vSU+4Y05jlSB/6EoAYFa/IednshflgjXauYtqKV8yUwU5tfApwPGVQKMFo/tKk+ShJa
         unq0xvCAX/oR2YId2Wqy7YMZOG+TRU5dYEBlqstH/UkKGUC39U98ZKEFnm6pMRpNDfM3
         jrSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790331; x=1798395131;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P29GUFGLzGf0qHTfmtDTSKJuCDS6uiRjQsxYqjcfUqk=;
        b=VedK7NqhgXbDXqE+X4Kap9ObHDmqB5Jrhdh49WFGumMXR5Phlq6ZxHju5LmV6AV9Mr
         MtQNLJ5KkaP7CZmxjuUwa4QsbvwXYfgqc/odL7ZLiMXqvi2sztTrubO+3lpfP+YtRtLE
         72aiQi6eWi956bfvx6Rz9LH5KVCy056BbGpR4E2LCYsTX38fdTXV69YmjFij66LDfdSA
         W9+CoU+dByYrmx4nNtZDPvcP44eikfskj1BK5gCD9l7NAzLu9sQw3a/Smuw36DDrtvMh
         yD6tzD0R0Qkr1c9tIVDWXfwp+Xr0hBMnyAvMsdAMLJHOJh14fCuPXX+q+901IICe+J4t
         Qn0A==
X-Gm-Message-State: AB4q+uGShL6lFNjelkbYvNI4z5h3d/RfQbgU/HKQomp4j9wwY3V5mXm7
	Qaaemkq6yxwkiG7vItXbaBLOlWwFcGv8jFgxbQvwIV7kdwRt6UzZ4jYmOK1xjA==
X-Gm-Gg: AZFdTZetPF0Wbc9XmyEsYQ9GADiV496xx8vsSF2qDCuQP6gUTET0+uB1Jvgw2oJI7ks
	6b3dnpr96r5BW4ojG+1hFlcbmDSXeqhWp5ceiEwyH9GV1kHF1oPUmpTYwDbEmCL98jGoDURogdg
	fw4caxd898w8bsdy784s8/EQn1PNrOKswVFzVzAfFHFtk55o560ZcCENT3zUeDLMPS6nMWl8T1p
	mPg4W6QWutd4IqcnhVebIhB0Cou7xHUfH5ZKe/LX3EK1Y5YEwmQOhky9DxdNFX3/51KPHr74PuK
	rJmzUV6ITe6iVvXq8fKHEIgk0A70rzA09pzTyx5SRi0G+JRCAs24yGqlHxDXNwUYrAlcN0jP6Jo
	OURMkJu0F66F/bGr+SnNHv6bGvqyadGMc/0ExUvvIq1I4sPySFBBYUqLF4WYtMbOtiVpA1h9md9
	Qr4zAUSthjdKqLBoS8L9zkg4AtPnAv6ZXDj36Q8ssrIdqcA952sGq9hgx6b1LMz3G8b4/xJSbDT
	Zs82I7CWL2sZFKqKrSPp/6A1Pg5P1zwKMbM0SENsBKHKxZ7tI2/FldFYt+f6Zk/XkXiBzfPs64X
	8T+Nd88DV7k9ZJ6wrIhyH/qe3CHbiB4Gsk/tlQOO3t0vklDIZaDh05SPjsNMRtMl2IXVA6KGvs2
	Jk3ZRh4/zAU4m1WZdYfb+6UWIT0j49y72skRLFYzhpA==
X-Received: by 2002:a5d:588c:0:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4ee5221607dmr12641501f8f.10.1797790330832;
        Sun, 20 Dec 2026 10:12:10 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db20:1100:ea35:878b:3ab4:9833])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeeeffdcfcsm12017165f8f.52.2026.12.20.10.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:12:10 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: raid56: device replace leaves stale parity over freed sectors
Date: Sun, 20 Dec 2026 19:12:09 +0100
Message-ID: <20261220181209.1017054-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============6991243088207738795=="
Content-Transfer-Encoding: 8bit

--===============6991243088207738795==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi,

after a device replace on raid5/6, losing another device can make
committed data unreadable, although the replace finished without
errors. For nodatasum files the read returns wrong data and no error.

Replace writes only sectors that belong to extents to the target
(has_extent in flush_scrub_stripes()). The parity on the other devices
still covers the free sectors, so it no longer matches.

The attached replace-stale.sh shows it: two 64K files a and b form the
two data columns of one full stripe. a is deleted, the device that
held a is replaced, and the filesystem is then mounted degraded:

            csum                           nodatasum
  raid5     EIO with b's device missing    wrong data, no error
  raid6     EIO with b's device and one    wrong data with only b's
  (4 devs)  parity device missing          device missing

The result is the same when the source device is missing during the
replace. Replacing the device that holds parity or b is fine.

A scrub after the replace fixes it, if no other device failed before
that, and it prints "no errors found".

Tested in a VM on for-next fbedd949320b and on the 7.5 pull request
(c14c62ee82a2). I found no existing report on the list. Johannes'
"[RFC 13/15] btrfs: implement delete of parity stripes" describes the
same constraint for the raid stripe tree.

Possible fixes, only as ideas: copy the free sectors too when the
vertical stripe has any extent, or rewrite the parity of those
stripes. Meanwhile a note in the docs to scrub after a raid56 replace
would help. Which way would you prefer?

The analysis and the script were done with the help of an AI assistant
(Claude).

Thanks,
Christoph

--===============6991243088207738795==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="replace-stale.sh"
MIME-Version: 1.0

#!/bin/bash
# btrfs raid5/6: "btrfs replace" copies only sectors that belong to extents,
# but the parity on the other devices still covers the free ones.
# Usage: replace-stale.sh [raid5|raid6] [nocsum] [missing]
#   nocsum:  mount with nodatasum    missing: source device is gone at replace time
# Needs root. Only touches loop devices it creates, but run it in a VM.
[ $UID = 0 ] || { echo "must be root"; exit 1; }
L=raid5; OPT=defaults; MISS=
for a in "$@"; do case $a in raid5|raid6) L=$a;; nocsum) OPT=nodatasum;; missing) MISS=1;; *) echo "unknown: $a"; exit 1;; esac; done
[ $L = raid5 ] && { N=3; MD=raid1; } || { N=4; MD=raid1c3; }
die() { echo "ERROR: $*"; exit 1; }
D=$(mktemp -d) && [ -n "$D" ] || die mktemp; M=$D/mnt; mkdir "$M" || die mkdir
loops=()
attach() { last=$(losetup "$@" --show -f) || die losetup; loops+=("$last"); }
detach() {
	local l
	if grep -q " $M " /proc/mounts; then umount "$M" || die umount; fi
	type udevadm >/dev/null 2>&1 && udevadm settle
	for l in "${loops[@]}"; do btrfs device scan --forget "$l" >/dev/null 2>&1; losetup -d "$l" || die "detach $l"; done
	loops=()
}
trap 'detach; rm -rf --one-file-system "$D"' EXIT
fill() { head -c 65536 /dev/zero | tr '\0' "$2" > "$1"; }
image() { [ "$1" = "$2" ] && echo "$D/d$((N + 1))" || echo "$D/d$1"; }	# $2 = replaced devid

# $1 = file to delete, $2 = file to keep, $3 = devid to replace or 0, $4 = scrub or empty
run() {
	local x y i bad clean= out id
	detach; rm -f "$D"/d[0-9]
	for i in $(seq $((N + 1))); do truncate -s 1G "$D/d$i"; attach "$D/d$i"; done
	mkfs.btrfs -q -f -d $L -m $MD "${loops[@]:0:$N}" >/dev/null 2>&1 || die mkfs
	btrfs device scan "${loops[@]:0:$N}" >/dev/null; mount -o $OPT "${loops[0]}" "$M" || die mount
	# Two 64K files, the two data columns of one full stripe. Then free one.
	fill "$M/a" A; fill "$M/b" B; sync; rm "$M/$1"; sync
	if [ $3 != 0 ] && [ $MISS ]; then
		detach
		for i in $(seq $((N + 1))); do [ $i = $3 ] || { attach "$D/d$i"; [ $i -le $N ] && btrfs device scan "$last" >/dev/null; }; done
		mount -o degraded,$OPT "${loops[0]}" "$M" || die "degraded rw mount"
	fi
	[ $3 = 0 ] || btrfs replace start -B -f $3 "${loops[-1]}" "$M" >/dev/null 2>&1 || die replace
	if [ "$4" = scrub ]; then
		out=$(btrfs scrub start -B "$M" 2>&1) || die scrub
		clean=" (scrub: $(echo "$out" | sed -n 's/^Error summary: *//p'))"
	fi
	id=$(btrfs filesystem show "$M" | sed -n 's/.*uuid: //p'); rm -f "/var/lib/btrfs/scrub.status.$id"
	fill "$D/ref" ${2^^}; bad=()
	for x in $(seq $N); do for y in $(seq $x $N); do
		[ $y != $x ] && [ $L = raid5 ] && continue
		detach
		for i in $(seq $N); do
			[ $i = $x ] || [ $i = $y ] && continue
			attach -r "$(image $i $3)"; btrfs device scan "$last" >/dev/null
		done
		mount -o degraded,ro "$last" "$M" || die "degraded mount"
		btrfs filesystem show "$M" 2>&1 | grep -qi missing || die "not degraded"
		[ -f "$M/$2" ] || die "file missing"
		[ $x = $y ] && i=$x || i=$x+$y
		if ! cat "$M/$2" > "$D/got" 2>/dev/null; then bad+=("$i:EIO"); elif ! cmp -s "$D/got" "$D/ref"; then bad+=("$i:WRONG_DATA"); fi
	done; done
	[ ${#bad[@]} = 0 ] && echo "ok$clean" || echo "$2 unreadable without devid ${bad[*]}$clean"
}

echo "$L $OPT ${MISS:+source missing}"
for p in "a b" "b a"; do for r in $(seq 0 $N); do
	printf 'delete %s, replace devid %d:         ' ${p% *} $r; run $p $r
	[ $r = 0 ] && continue
	printf 'delete %s, replace devid %d, scrub:  ' ${p% *} $r; run $p $r scrub
done; done

--===============6991243088207738795==--
