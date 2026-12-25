Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218119;
	b=Exnuq1PUA3C+oUswSrfH7OmKRl/IRn3jjoDyH9aF99e+1+gINHme/gPORfHdtpLiWE/2
	 ZxuYYHs7+VTftB64V90n3+ZujtkAZ6k/1fjMBBy0OQS1QD0iWixNxBZ4lkwhgrC4Hverp
	 GQzWQjWytpFpBkkzTv+NCZJpHWp84Ac3ky8wYt4PUmeZL9Flma9jgPDqeSL+YEoUZeu2N
	 FdsGyyY+npH/7g/TIVsgzp2oLlC3tDmc9UJ4zPs7kQV4bSQVep8exivzTYFzLQjhGRWJY
	 VxLyBa2I2uzD2lgQJ5u9bQzZ9iQaxLsnZHGjYBiW+T3eF9+s/2Ev3LIqZcDmpocnKNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MF2lJvRrftZS5zPP2buVSxbgOTe+TiHfDMB8s5DdxM4=;
	b=m4OAQuLOF57TUxMZfinkV51x8UVhFezDb3saxoqqhdFx1KP/Xi1SvvC3YL+BEQ3DCsgp
	 KBJYXz94YNoA6AIfAi8ZKcNK3jvOGriunZ8+BPfHJE1WLi0waL+hPsW3X07Vt+IgOhqOd
	 AqNoo3PhypQLteEhqwowXK+OJLA6tO3BYP509cb+F2Eb8m4zSsh2rveFwzF6Am5zy5SZA
	 VNQI9IkihC2Ry3EM8dVC7u5rfg0QRa5tMWBN+jzusK3JZSCdXL0NQzf7i6w64J0NdrGFs
	 GlI/xGmhrRoXgRdCbjol87qrEpEdUU0/ZIixCsZvFal8OCC02it2CLkAP3lpRm9kr4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7qYOsFg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E302606A327
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 17:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E302606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7qYOsFg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1558506f8f.1
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 09:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218117; x=1798822917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MF2lJvRrftZS5zPP2buVSxbgOTe+TiHfDMB8s5DdxM4=;
        b=E7qYOsFgezDONlppVMdY/Q4789hgh+2H+bz3tC0XdvK0l923FaC3zAN0dpyfY8hQ3v
         x4o9+KKm2lhYV9/DMJcD2rYGQcxOvo8mtq68SdZKLrAWeq0N7juLcg9knUyIQLLEW52I
         iCoAH0+EsqCN3V4DtntFSKAflWce46Ya2SlKnMohVs602vcr7NfrvDvLp0mpywx48nab
         uhrtgrf8bP87IefgvJrTMfeQCWXqzP+jykVPOpDYwDMyUKxM0OcIfoZDtIpdMGAOS4sm
         Ttb5nPU/mAAzhxS6omKm0QZVaf5P9LQTiHD/jNEPCOd2Jh8TNXVFxu4oyJDSEbNgwGLd
         gPGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218117; x=1798822917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MF2lJvRrftZS5zPP2buVSxbgOTe+TiHfDMB8s5DdxM4=;
        b=jKDWbHBMLqJEtnYCNb++CfS89c1Occq//oeNhi++VOdqCXrqLswS215rjYpQdfQ5uu
         /PC9xYqvUGYZpT8PZAXZyHZJnKGRHzUGlq2rp6tGWEhD7xCfry2FXi2hjWZgK2nAfBs7
         DCN+CFuM6KbK1t3UXBMCwt3CKpiaO3qv8N/P8hkr8F4RCpKdkyXInNMDW4VCeiOL1l4Y
         otZDpn6M1E1cNH42ePZ2Q5tRelHLkUMoP01myb7kA7JJ+GkM6BQWIO6wWTay4nmxIXEs
         OTgsaSK8qqQhOAsdI5sxvIQBrd89YRd7T7/2Tb8Gf8cXe8zL+mEbV/xDKpwuRvfZPfVL
         MqJQ==
X-Gm-Message-State: AB4q+uEASnzC2JsRIK4bw7es7VyC0fiMSC4kqkBL52eaGj/9rUqlTKhq
	rjtqgA9VZzRyKUQszS4fAklAHsBix3KnP+1xYeF6GA9v59a2vZR4zhdDqLgOGA==
X-Gm-Gg: AZFdTZdY5CwNOdb6UDleTo+191MPLi0ubsNhexSSVubrX6amPRfIXHfvN1lI1g17U8I
	nGVPyqYiIpFiu6iHF23aBUBfp+/5gMzBXE+3LJIbTPLNnbHY5tAeB0ZMEEbkRr+HuB7JjSIZfAN
	E1Ckk83YtnKnk5M0tEYkLn5og6ZNZ4JxJgoyobB+dvhS5pZrRixbXjXep7rzfUt8AI52s0qpzVq
	hXjFSwRVbMWHUEpuC5fR81BZLdawP3aftTLsDRjPrCzYoQrElqyUBLzntgiY+HivKbXKUyBCJCE
	GROxn7UTzlXG7dPREujEhJG7ecNKHAYs9AXaJb+XtoXJThvnZWUp9W63ss+XC9izoXjPmq1SHkx
	HdBLo1owNhlDYvxxyZumuca/EnJ8Agj7MY/per2/t4JEt9W9mdOV4OuNz03CieFr3TXNJ3zWoA3
	3YPXLL/3r0Shb1K7T1aihoQ0lc4j5jPbQBddzkOKGXqnWXIK9Mxf+jS9Hg9qzt6/JnWwQf2kGFX
	C0HlgpZO2fhmAqbVFkTcL3z/BYQqdMOq48HeeiR+mHiTCj6gETItz4vDP6q9yQsQiroSd1jMlYx
	RhCQn/aFNQYychSvosZdcjlGf++DGdLmIqX/4NX0huj40O/+RnyvHl397sahthVnUd+UiQx1weg
	KpIk91Br84a44OlYc3bkR5WfMD6iQ7G91eac/x+2eLg==
X-Received: by 2002:a05:6000:2c13:b0:4f1:5b81:4dd9 with SMTP id ffacd0b85a97d-4f15b8156c4mr2747232f8f.22.1798218117433;
        Fri, 25 Dec 2026 09:01:57 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm44148695f8f.17.2026.12.25.09.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:01:57 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for replace -r
Date: Fri, 25 Dec 2026 18:01:53 +0100
Message-ID: <20261225170154.784839-3-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225170154.784839-1-caberliner@gmail.com>
References: <20261225170154.784839-1-caberliner@gmail.com>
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

With "btrfs replace start -r", scrub_submit_initial_read() starts with the
next mirror to avoid the source device. It does this for every stripe,
without checking which device the stripe is on.

When a P/Q stripe is replaced, scrub_raid56_parity_stripe() also calls it
for the data stripes. These are all on other devices, and for RAID56 the
next mirror is a rebuild from P. If P is on the source device, -r makes
btrfs read the source device instead of avoiding it.

If that P is wrong, the rebuilt data is wrong too. This is only noticed
for metadata and for data with a checksum. All other sectors are used as
they are to calculate the new P, which can then be wrong as well. A later
rebuild from it returns wrong data.

Fix it by only trying the next mirror first if the stripe is on the source
device. Stripes on missing devices are handled as before.

The old P/Q itself is still read, but only to compare it.

This can be reproduced with an old device that returns garbage, which is
what -r is for ($dev1 to $dev5 are 1G each, with only 3 devices the two
wrong data stripes cancel each other out):

  mkfs.btrfs -f -d raid5 -m raid1c3 $dev1 $dev2 $dev3 $dev4
  mount -o nodatasum $dev1 $mnt
  head -c 192M /dev/urandom > $mnt/file
  sync
  md5sum $mnt/file
  umount $mnt
  dd if=/dev/urandom of=$dev2 bs=1M seek=65 count=900 conv=notrunc
  mount $dev1 $mnt
  btrfs replace start -B -f -r 2 $dev5 $mnt
  md5sum $mnt/file		# good
  umount $mnt
  btrfs device scan --forget
  wipefs -a $dev1
  btrfs device scan
  mount -o degraded,ro $dev3 $mnt
  md5sum $mnt/file		# wrong without this patch

Fixes: 1009254bf22a ("btrfs: scrub: use scrub_stripe to implement RAID56 P/Q scrub")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/scrub.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index 60eb8004a3b..e1b26b16fa1 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -1955,6 +1955,29 @@ static void scrub_submit_extent_sector_read(struct scrub_stripe *stripe)
 	}
 }
 
+/*
+ * For dev-replace, try the next mirror first if the device is missing, or if
+ * it is the source device and the user asks to avoid it.
+ */
+static bool scrub_should_avoid_dev(const struct scrub_ctx *sctx,
+				   const struct btrfs_device *dev)
+{
+	const struct btrfs_dev_replace *dev_replace = &sctx->fs_info->dev_replace;
+
+	if (!sctx->is_dev_replace)
+		return false;
+	if (!dev->bdev)
+		return true;
+	/*
+	 * When replacing a P/Q stripe, the data stripes are on other devices.
+	 * Their next mirror is a rebuild, which can read from the source device.
+	 */
+	if (dev != dev_replace->srcdev)
+		return false;
+	return dev_replace->cont_reading_from_srcdev_mode ==
+	       BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_AVOID;
+}
+
 static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 				      struct scrub_stripe *stripe)
 {
@@ -1979,14 +2002,7 @@ static void scrub_submit_initial_read(struct scrub_ctx *sctx,
 		scrub_bio_add_sector(bbio, stripe, cur);
 	scrub_stripe_get_io(stripe);
 
-	/*
-	 * For dev-replace, either user asks to avoid the source dev, or
-	 * the device is missing, we try the next mirror instead.
-	 */
-	if (sctx->is_dev_replace &&
-	    (fs_info->dev_replace.cont_reading_from_srcdev_mode ==
-	     BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_AVOID ||
-	     !stripe->dev->bdev)) {
+	if (scrub_should_avoid_dev(sctx, stripe->dev)) {
 		int num_copies = btrfs_num_copies(fs_info, stripe->bg->start,
 						  stripe->bg->length);
 
-- 
2.98.0

