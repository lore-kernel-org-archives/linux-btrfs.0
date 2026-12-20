Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777576;
	b=3y2JmGvRMp3MXdg/2y3csSX9NpgYvSSfLBQKE+jlUuuJ9pHjJcnG0qC7DeeUjqs9JRwF
	 See40JQd+vCjvvi4U2hMzPECJFBTs02gN3A5Q5WDTIl2nP6OlZDTnB5/usI2jcd2NqyVX
	 IYJXGzDhrd3/8wIYOJA7G43gXALR0UqeSqJQ451xulCOTVqp418w6CoMw1d8qxuV+7m0x
	 XS8LBcIFe3OigT19Or+/JSrXEwI1ht18IbkJ4KNoj4NJr2bBlr2A0IseOVVJFi1R7IqCg
	 M/TLxlD8wyhqOaAMKRYiQqYATlMYbdW9QouWZI1px65H3T2qqhXCcy+ATTpHq6l8TAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZAbDj6xs+/WfFjokubln7uKN5Ly7sZLpC1L9ErZGG7s=;
	b=LdmJIQ92LJecjZjQDheNoViFy4hv0uF0fqXtinvsats6m79j8OjLCyToubhn4qL2PqoE
	 WWu3Xjg/nC5EsSyWCLLRBGGT06LyZVh40ODI89vIwwq5lBZEbWyZ1/w5zMgEuJWWQi7OT
	 Pi3VnXLN78GdwWuUi4NTn8v/v1a0dS3bSkm1ifsemnENLzecFBLMVB5yTLV4dLfZgU8ZB
	 kTDQDERUlV2J9BY2u8G1k2XzGJkFe99fiZjpY2D2BLJI2SbqriF3nbYC7VDR6Vl6LT1vv
	 ZULRdWcgj5tY40IC32K3onJME3eCbZnZeGY2ypNW79MGRXurP/DKPoWTnLtsjoK1BMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQaogpRv;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD682606A32F
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 14:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD682606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GQaogpRv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso123349f8f.3
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 06:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777574; x=1798382374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZAbDj6xs+/WfFjokubln7uKN5Ly7sZLpC1L9ErZGG7s=;
        b=GQaogpRvNP5HvtRsWVpUK9BYRF8SIeAFyftQlOaTaWwsiKygiuMKNL5PVQ+cO5qQpf
         4fEE6fJ5QHhIlUiqzH/mBzsjXxMKX2rCq10fjgFw6wHO8L90p172qg267P9eDclAt4i9
         RD04jsq9WxeDjbj1wQg2lvQwf6dIQOt8z6NHy5iN65TmbgYFRTR4Z32hRgZ6PLSm3Yvr
         qUkx9ugCOYt5YOLMjrQDQAaOO9Eh8n6WG4eP35gPw/rUsvgwll6TJXV01GjTdcZ7RQGo
         8o8YIQ2BcjA88sAdZ715N4dZJRkq/ut9EKseVV6y8p+hyPPtEF5LGpZT0w7s4SWzsPQ5
         Becw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777574; x=1798382374;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZAbDj6xs+/WfFjokubln7uKN5Ly7sZLpC1L9ErZGG7s=;
        b=peETz0pqUSBgP8T8J//D5Vm07wN312E0BTD3kxYZwNWqjRNvMuBkBNugBX+8xAQXid
         LOgh8jngDXNPdz74VxL72WskzsI0uWyLXSsFW3RLoORiAHvTqAs035Z1ZsAMqIUj27+p
         GvDd7r4dHoJG6UkDe/kGFPenbyHVPMpq7f5f2/o2xPjqS0KoPf6hlqqZDlSJqkdXDR8i
         FGmKXNHOG3m+wWLARtdfg79OhcFB0S65SRZKHVjTepPsrQoeFvhADyoomqC2xSCQL2wM
         t49EMNKcNy/1zooA8UjOLcqNRDC5b4Z6dnx9GjJdaP/wrdyLmDBlp6YIV7MArWu0gfKz
         GkVQ==
X-Gm-Message-State: AB4q+uEk8LrwS5TLNcyb4ufai9cdcsjJQ/KODjt0x42CjqIzG8NtzkYj
	P1MMJ9+1wnoyDzSg4/Wyciec98MBRLmE8fr2Qh4L1s8Y0UJC7mdVps/4
X-Gm-Gg: AZFdTZchGqgohwaLWh5doCSu9kQK1ZABNblCdGCZyEEKo+UFh28R42bWF0lDQERbtzd
	d4qT+8okFlEcvE0VRdldCLZ8zigKcfaSJBgt9Ip/Fd32w8NFYyzn1PChdln5uqjQ29nn4GwkGfP
	K3dALIUv0HbJsNUgrYFhIlCyNNSrOdtrvSp4AbXPfJ099ZEufj/EgzmDbuJFV5i5rNP3mdX6cHA
	puNtH/yAba4hQqBbs2IhX9V6DbL1q435iKxYjj2yZESf30o6m2Bwws+sfM1hSppfp39IYGqYz4F
	EYmREzgOkzgqscUCP4N6V6j7+ZXO6Z8cTVLyz9OLviBMtEZKT7O3xlxLos8+jwKHUtU0chtRsUv
	IJ0yomvGZRZ/sR53uV5N5LF7NbtHP4/uBHKb4z3eCugzleCUNlJXnml60Mdk8xie9FptQIcnUne
	Rpe5suztZB/wTk28KnTIsghcAgYeM/lgAMUKY5LN8A0GwZutTqq1NFiVkmen9wXZ5vVP9o2+VsH
	/FrtVJL7+WnAus0SKDk684sXswx0TwJGZZ6/7tM0gXaRzR2DCFjmUJg3PANAgGqImrKK1wP1Fqv
	UMZtn1hhlWiSSI4ZHGNqlZ284hNhlHuIeK4g8dsJLPu+FjYI6ChrOg6ysQX60n+YsQjZuBBOHCX
	/WHSczPZqBcTVpIJ3hd0WkkXLrI6S0YD3pr68yEfMASM=
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr72732095e9.30.1797777574028;
        Sun, 20 Dec 2026 06:39:34 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db20:1100:ea35:878b:3ab4:9833])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm141336405e9.14.2026.12.20.06.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:33 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <quwenruo.btrfs@gmx.com>
Subject: Re: [RFC 00/15] btrfs: RAID5 with RAID stripe-tree (zoned + non-zoned)
Date: Sun, 20 Dec 2026 15:39:32 +0100
Message-ID: <20261220143932.243156-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260619090211.497100-1-johannes.thumshirn@wdc.com>
References: <20260619090211.497100-1-johannes.thumshirn@wdc.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============7944767558308866269=="
Content-Transfer-Encoding: 8bit

--===============7944767558308866269==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Hi Johannes,

I tested your 15 patches on top of 9e37d187e1 (btrfs tree, 30 June
2026) in a VM with KASAN, using three and four non-zoned loop devices,
data raid5 and metadata raid1c3. I did not test zoned.

With all devices healthy I already lose data. map_blocks_raid56_write()
sets stripe_offset to 0, and btrfs_submit_raid56_write() then uses the
column start as the physical address. A write that begins in the middle
of a 64K column lands at the start of the column and overwrites what is
there. A 4K file followed by a 64K file get stripe tree items with the
same physical address, and the 4K file is lost. I assume zone append
hides this on zoned devices, but that is a guess. The small diff below
fixes it in my tests.

The second problem looks like a design question, and the diff does not
address it. On non-zoned devices the parity still goes to the fixed
geometric location. When a later transaction writes into free space of
a full stripe that already holds committed data, the new stripe set
starts from a zeroed parity buffer and overwrites the old parity, which
then covers only the new data. Two 64K files with a sync after each are
enough: with the device holding one of them missing, that file returns
EIO. No crash is needed, and classic raid5 passes the same test.

With the diff and two later fixes from for-next applied (890e2e8ea110
and 7b735b3f53), a random write load still lost 2 to 5 of 28 files with
one device missing. When only full stripes were written, nothing was
lost, which fits Qu's suggestion in this thread to avoid partial
stripes.

Is the plan for non-zoned to only ever write full stripes, or to
allocate a new location for the parity? And is there a newer version of
the series I should test instead?

A reproducer is attached (repro.sh). The analysis, the diff and the
script were made with the help of an AI assistant (Claude).

Thanks,
Christoph

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 3211f00538..2b4f6e919b 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -7315,9 +7315,23 @@ int btrfs_map_block(struct btrfs_fs_info *fs_info, enum btrfs_map_op op,
 		 * RAID56 write with RAID stripe-tree needs to split the write
 		 * on the stripe boundary.
 		 */
-		if (io_geom.use_rst)
-			*length = min_t(u64, *length,
-					BTRFS_STRIPE_LEN - io_geom.stripe_offset);
+		if (io_geom.use_rst && op == BTRFS_MAP_WRITE) {
+			const u32 offset = (logical - bioc->full_stripe_logical) &
+					   BTRFS_STRIPE_LEN_MASK;
+
+			/*
+			 * map_blocks_raid56_write() maps the full stripe and
+			 * clears stripe_offset. The data column is submitted
+			 * on its own here, so it has to start at the offset
+			 * inside the column, otherwise it overwrites whatever
+			 * is already stored at the start of the column. The
+			 * parity is always written for the whole column.
+			 */
+			for (int i = 0; i < nr_data_stripes(map); i++)
+				bioc->stripes[i].physical += offset;
+
+			*length = min_t(u64, *length, BTRFS_STRIPE_LEN - offset);
+		}
 	} else {
 		/*
 		 * For all other non-RAID56 profiles, just copy the target

--===============7944767558308866269==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="repro.sh"
MIME-Version: 1.0

#!/bin/bash
# RST RAID5 on non-zoned devices: two reproducers. Run as root in a throwaway
# VM: it detaches all loop devices. Needs btrfs-progs with --enable-experimental.
D=${D:-/tmp/rst}; M=${M:-/mnt}; mkdir -p $D

setup() {
	umount $M 2>/dev/null; losetup -D; devs=()
	for i in 1 2 3; do
		rm -f $D/d$i; truncate -s 1G $D/d$i
		devs+=($(losetup -f --show $D/d$i))
	done
	mkfs.btrfs -q -f -O raid-stripe-tree -d raid5 -m raid1c3 "${devs[@]}" >/dev/null 2>&1
	btrfs device scan >/dev/null
	mount ${devs[0]} $M
}
fill() { head -c $2 /dev/zero | tr '\0' $3 > $1; }
check() { cmp $1 $2 && echo "$3: OK" || echo "$3: LOST"; }

echo "== 1: write at an offset inside a data column, all devices present"
setup
fill $D/a 4096 A; fill $D/b 65536 B
cp $D/a $M/a; cp $D/b $M/b; sync
umount $M; mount ${devs[0]} $M
check $M/a $D/a "case 1, file a"; check $M/b $D/b "case 1, file b"
btrfs inspect-internal dump-tree -t 12 ${devs[0]} | grep -A1 'RAID_STRIPE '

echo "== 2: second commit into the same full stripe, then lose one device"
for lost in 0 1; do
	setup
	fill $D/a 65536 A; fill $D/b 65536 B
	cp $D/a $M/a; sync
	cp $D/b $M/b; sync
	umount $M; losetup -d ${devs[$lost]}; sleep 1
	btrfs device scan --forget
	for i in 0 1 2; do [ $i = $lost ] || btrfs device scan ${devs[$i]} >/dev/null; done
	mount -o degraded,ro ${devs[2]} $M
	check $M/a $D/a "case 2, without devid $((lost + 1)), file a"
	check $M/b $D/b "case 2, without devid $((lost + 1)), file b"
done
umount $M; losetup -D

--===============7944767558308866269==--
