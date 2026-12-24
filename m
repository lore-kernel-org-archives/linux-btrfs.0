Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106874;
	b=HZKzcSPMDqRhCo9XL3EkCMoCYtUWrv28e1sq5igmRBK7QMzj1PZAOGqFxplosyn3izvT
	 6LgLyGiWxg5Og3YQlvqG0B0eqGXNUjLBXfBOkzRTiW3WpA5EUQeP593cYCEEeCvSCQEXW
	 HaNEF8uxsyg9lN3XxOQl3CZQFXXwljksiY8dFiMiVb+FSCnP6qUmWbLr0HmCHSSH+eXk8
	 0DokHNXFM+vEEaUf/EWw0xmTca8kEUftUNnEl5ZPiyZ2q13c/7VpIwkhEKYFe0sv85PFh
	 YCY1qDY4nfB61kZ9vWH/R1cYO5s8eL+Gui1KxSZCDsgU5kdH1xKAWpQg7vcEDe81FJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ayP20fzmPd0izPxvAZ7O0NCYySsT5yRM3QeAUBrhHk=;
	b=QnHnM94K3i4UkHHBcyDfJ0tS23DcbImgAkMiHY2vbPqUwdX3xfgaGxi8xvVHuBQM8NU+
	 +dc+JdAOfWcYdnos2nSugh6LGcvleevFtaDbBUSMSj//Cf/uVOzGpXj+0OCi+2lUBJcsG
	 jUViT/VG2SOjjz4bCnClLMt2Ir/n88aKUhnfod77H+FkEc01RLHcl/URX19occm5/jphG
	 5TtYldfHbDqsuA5sPu8WBNMby8i5smduZLlOrRdYDX1bXLsE0WCgkO6cYyp/+J8BImPml
	 OoeS8h9eECEJWA1SYm1zJXyrFSH6lZR9P/FewRF3HatI6EO3ryxtb/2NLM/z7ewsL3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9ySHNRd;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033A5606A32A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 033A5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9ySHNRd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1287824f8f.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106872; x=1798711672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ayP20fzmPd0izPxvAZ7O0NCYySsT5yRM3QeAUBrhHk=;
        b=v9ySHNRd8NmmOAppn8RIQuJASOGjdg2AImyNzkHfo8MoHFl+SZg527j3GlZgu++em/
         0LPlKCCKBxtU7UTCuCHrcH3jn3E6RG77EqwuJVtcZMJR1UiKdh96vnDLYyadnQ+ER0lT
         is7U7xbRiYx81VGxCdFFAPInFJBagL2/PrKvRhx4brTMVhAzNsl28CccmlIIrWdSvEI5
         E4ch8Hwo0gZNtZpqvN/fpVoMX+iHpq6p4m4hVO6IzZ6OwE5/7HUkZHJlbmIizjgnEALU
         EsKkvMtjzEGbLGor1qro6lGKjOftW75GcXywdauCVu6bSYiVdy8mBeD43t8IiQdAyNlF
         wu/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106872; x=1798711672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ayP20fzmPd0izPxvAZ7O0NCYySsT5yRM3QeAUBrhHk=;
        b=AyivNNnR0x++2ERgfyumDPHSlg8Cb01oPHySeA9XRcunVZahn9JJ9+WSpTAd1Vp+hB
         HRp1nyUNZxlG39QKqFTYP+JxtBislIv/CLl/ovMeMm79h4ewN2Lxf2x6ebx1PnWK1NUM
         iHXvaBbRUdu/5D1eAuSMKD2hu6yc+oWYIwIGhdFMTIr3HfM2RTlUfaaUm44kmbSU4lBn
         oC2/NyutTENYYIDfE8mWlh9Att4FleKErkZOt0U7Q39YIyf4MaeKpRONvnWHXBvGUzHA
         arEtrTJijc0gsxtu3ROLm3zEsfdDgP399VElEH4vvU75Z2rhkK2Ux/WuAPxDGRSqtkFf
         ALRg==
X-Gm-Message-State: AB4q+uHJvWCPXL4mEEOJfW7y5o+GN50I9w9EPdCot0W3dzDr8iDOt5Tt
	m0kennIjc08rqNR2qd/a2F5UctivU/jSx8EDrBrgrKgeQjvGJYQ5TM6l
X-Gm-Gg: AZFdTZfCK377lodNZgnrM8nlquDJRN9h2c08uKFxD1Y3yXIZzn/cDeIZyQ5TNbI6aGC
	ohSW27yHD8psQ2sKdI0gLU4tZ1OZuH9HK4rhYeOr551SSO+5q0Sv1PQJq2L0HfC4AbKgnWLUvNM
	ct6Y2OHLMvuOJ3rig6ehP61eY59LsabL2W/udztdTHKdPW147XVvtyYkIbDBUMJkw63wODD/9jC
	/P4dQUNkgYCyk4XtvztmYnBC7xHnPCh4wrchdlfa/JpajxRkBNWecJmCfepHj1SbcUrpDdppEtw
	7aU/wLCC40kvJfmK1RvG3jJIMBSc0g08l6k44ryIAs2e5/U7+EOOyNPi7lH4s1IzP3Jgu0Kggu3
	CRb8mfKcLu5JuC6K925g5W4Z3hmxmpr4ou5eTGXdHBmJMsbsEW7DG/IOm791eQJ9qst0bCbl6VZ
	MtYyXuoUJQ6OD7SPCR6Bgw3XY/xg5698V53i/kHSOBdICjdaRWz1oMR2IBlUZ5CgtW0a6q2f9UL
	BtN+sMgBKjU/ceRngbiwX8hGEfj0dB2uSSY0vBaz63xcM/uRQvgMMFAkxFTSx9VNvBMGT8MCFX/
	/Mj0/1dAOCnKZwB6XShJN2vtBqHn/LYYg2Ai/l/tjc8B5wcU0hTe2HwJ8kaanMg7vaI/bCk2B1a
	E3ap1+a5eqQA5NZ7xZUHxaixA7rbR06CGiHCYxViv6skMAoOx/wLQOlISANlDk0A=
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdcf8c0e83mr130753125e9.35.1798106872182;
        Thu, 24 Dec 2026 02:07:52 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm374226815e9.1.2026.12.24.02.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:51 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests 1/2] btrfs: test read repair with a different bad block on each mirror
Date: Thu, 24 Dec 2026 11:07:49 +0100
Message-ID: <20261224100750.564578-2-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224100750.564578-1-caberliner@gmail.com>
References: <20261224100750.564578-1-caberliner@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Read two blocks of a RAID1 file with one direct read. The first block is
unreadable on one device, and the second block on the other one.

On an unfixed kernel the read fails with -EIO, although there is a good
copy of each block. The bad block fails the whole read on the first
mirror, and the repair then never tries that mirror again for the other
block. This is fixed by the following kernel patch:

  btrfs: retry the failed mirror for each block in the read repair

Link: https://lore.kernel.org/linux-btrfs/20261224100735.564359-4-caberliner@gmail.com/
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 tests/btrfs/369     | 103 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |   2 +
 2 files changed, 105 insertions(+)
 create mode 100755 tests/btrfs/369
 create mode 100644 tests/btrfs/369.out

diff --git a/tests/btrfs/369 b/tests/btrfs/369
new file mode 100755
index 00000000..91ed8b94
--- /dev/null
+++ b/tests/btrfs/369
@@ -0,0 +1,103 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christoph Berliner.  All Rights Reserved.
+#
+# FS QA Test 369
+#
+# Read two blocks of a RAID1 file with one read. The first block is unreadable
+# on one device and the second block on the other one, so no mirror can serve
+# the whole read, but there is still a good copy of each block.
+#
+. ./common/preamble
+_begin_fstest auto quick raid read_repair
+
+dust1=dust-test.$seq.1
+dust2=dust-test.$seq.2
+
+_cleanup()
+{
+	cd /
+	_unmount $SCRATCH_MNT &> /dev/null
+	_dmsetup_remove $dust1
+	_dmsetup_remove $dust2
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch_dev_pool 2
+_require_dm_target dust
+_require_odirect
+# The test needs the two blocks next to each other on disk.
+_require_no_compress
+# No RAID1 for data without the raid-stripe-tree feature on zoned devices.
+_require_non_zoned_device "$SCRATCH_DEV"
+_require_btrfs_command inspect-internal dump-tree
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"btrfs: retry the failed mirror for each block in the read repair"
+
+create_dust()
+{
+	_dmsetup_create $1 --table "0 $(blockdev --getsz $2) dust $2 0 512" || \
+		_fail "failed to create dust device"
+}
+
+# Print the start of the chunk at $logical on the device with the given devid.
+get_physical()
+{
+	$BTRFS_UTIL_PROG inspect-internal dump-tree -t chunk \
+		/dev/mapper/$dust1 2>> $seqres.full | \
+		grep -A 8 "CHUNK_ITEM $logical)" | grep "devid $1 " | \
+		$AWK_PROG '{ print $6 }'
+}
+
+_scratch_dev_pool_get 2
+create_dust $dust1 $(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $1 }')
+create_dust $dust2 $(echo $SCRATCH_DEV_POOL | $AWK_PROG '{ print $2 }')
+
+_mkfs_dev -d raid1 -m raid1 /dev/mapper/$dust1 /dev/mapper/$dust2
+no_v1_cache=$(SCRATCH_DEV=/dev/mapper/$dust1 _btrfs_no_v1_cache_opt)
+_mount $(_common_dev_mount_options) $no_v1_cache /dev/mapper/$dust1 \
+	$SCRATCH_MNT || _fail "mount failed"
+
+# Write both blocks with one direct write to get one extent.
+blksz=$(_get_block_size $SCRATCH_MNT)
+size=$((2 * blksz))
+$XFS_IO_PROG -f -c "pwrite -S 0xaa 0 $blksz" -c "pwrite -S 0xbb $blksz $blksz" \
+	$tmp.data >> $seqres.full
+$XFS_IO_PROG -f -d -c "pwrite -i $tmp.data -b $size 0 $size" \
+	$SCRATCH_MNT/foobar >> $seqres.full
+sync
+
+# This is the first data extent, so it is at the start of the data chunk.
+logical=$(_btrfs_get_first_logical $SCRATCH_MNT/foobar)
+physical1=$(get_physical 1)
+physical2=$(get_physical 2)
+echo "logical $logical physical $physical1 $physical2" >> $seqres.full
+[ -n "$physical1" -a -n "$physical2" ] || _fail "extent is not at a chunk start"
+
+$DMSETUP_PROG message $dust1 0 addbadblock $((physical1 / 512))
+$DMSETUP_PROG message $dust2 0 addbadblock $(((physical2 + blksz) / 512))
+$DMSETUP_PROG message $dust1 0 enable
+$DMSETUP_PROG message $dust2 0 enable
+
+# Direct IO, as a buffered read would try the blocks again one by one.
+$XFS_IO_PROG -c "pread -q -v 0 $size" $tmp.data > $tmp.expected
+$XFS_IO_PROG -d -c "pread -q -v -b $size 0 $size" $SCRATCH_MNT/foobar \
+	> $tmp.read
+cmp $tmp.expected $tmp.read
+
+# Make sure that the read did hit both bad blocks.
+$BTRFS_UTIL_PROG device stats $SCRATCH_MNT > $tmp.stats
+cat $tmp.stats >> $seqres.full
+[ $(grep -c "read_io_errs *[1-9]" $tmp.stats) -eq 2 ] || \
+	echo "no read error on at least one device"
+
+_unmount $SCRATCH_MNT
+_dmsetup_remove $dust1
+_dmsetup_remove $dust2
+_scratch_dev_pool_put
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/btrfs/369.out b/tests/btrfs/369.out
new file mode 100644
index 00000000..65fd0b64
--- /dev/null
+++ b/tests/btrfs/369.out
@@ -0,0 +1,2 @@
+QA output created by 369
+Silence is golden
-- 
2.98.0

