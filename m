Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119207;
	b=N+icwtI0eepEkjQlvT933kfi3wn+bgNwyRbS7/2oD5ycf5fUmhVhJa0tzBarRpfFJqnx
	 rM4gegu/BCfZoLCEfpoAnvnRObL1usWCw9+0l5S4WSZ23HWgJSDbPa7blzRi0GaaZlRix
	 YWY35tczLbzdeJw9n4A0SsOk4PxwKVLuY8pvn4Tz5HscA3g4wWwooCSpcsSzSWnotVSWc
	 5ngRq0ufF7ulYFLtT/s9c4MkDVv8u2MX7GQALYMFSNyTszabazYXZwBgXRag50HlZs/x8
	 kFgK76Md7ZIylizWJamAdhoaMBNNo2KEwPD5xQuaI3DIzUozcbDWgiEai3WJwrjbxqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Pwnh1CxuVpHRvAyt9spS2sIlXwvq5/xKHq2GC+h6U1o=;
	b=VhwGqouA9K9RLuHPGC47tRHuRKFf/+lJQH0Fo2cP1wd6yO3BJIJullygzIkVQmQzaiNq
	 cRSNzPhEIrZttkGMdxdURKYgZ4RTbh8/uatwUo8IrsmP+Aurgu2//vD3NnwydInQsC3/U
	 ajHt5DHE2p8et9eVKdBJ9s0wGpeyTUhvsEWlJUcN40Mq4MD9ovOF4Dfih9FmefKcJZw2p
	 d1wi/UuE3qMrEhbQOLaV+qeTpHnyqx7mqpId/d5uPq3f1G3xNzeJAtmXF+tX1HwCkZC7t
	 gbqt7tvUlxzuMGjTZMT7KLUI9MbOaSmSKCqQnlEG2W1qtkMDvXbrPk/pRYJH9dq2BnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtLEFAXT;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0288606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 13:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0288606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtLEFAXT
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598e30a5a8so413772866b.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 05:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119205; x=1798724005; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pwnh1CxuVpHRvAyt9spS2sIlXwvq5/xKHq2GC+h6U1o=;
        b=AtLEFAXTaBEkPf1HWqi0CmveXBYm3/OaNpXyy/vwRdanXr3ORqEjcw//P3fhck+73D
         LQcXJEMAb7MYATAamBm0Ogp9XA89mDsebrFaAUHneuIySYMwmlzLf79u9JnSFFb9Brmx
         yElKW2AculG8FTX0XESIKu7LeRNbCkH3/WE8wgYxxwSXkqqZKNoAtGx9wKpYNnnSwxSX
         MZylgsa/zIDwJd6okDjHOx63CnpuJaywPag+U2K1Afi7NL7x+zn7oo996eLmUiF7z7Rn
         vOP+9HyWlusdCrwBVXrr9dPG6dHlwZ4akGJOnCmoHgBWqJavlq1PqleRjxOk8SnUGu+s
         nBCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119205; x=1798724005;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pwnh1CxuVpHRvAyt9spS2sIlXwvq5/xKHq2GC+h6U1o=;
        b=oA6ijZPny1vF6CdEMJXwmK7Gb+wPXt9RPVXvtWeJO08nfIPHZWaIBJhzLsq6L8CShd
         3bhntu+MAmW5/+AgIO0R91lG4q2o23YItV7HyiiKEA//kRfBcjkTbNVoXZvM4dC5ME4A
         S/ttgEFkwEe6peXQn3b6dJyrBT0rl8+cONirsmBxmcEybHVeoMFt120j/ZZWOQmNQE9D
         TlHuyRO8iUQUphlgJe7e626Q0KuGCKEFsECA3FaVACTgJ1YrHYfGupM6VLzbo98johYE
         HjL2+yYkEbRF26KKPGNTjy7OHaymhnzLdtJZKbtqG3qqXFgewLQ+VqhxVHOO3v2tGn16
         YvPg==
X-Forwarded-Encrypted: i=1; AL+hErEOwwcbcixq2cpiUm8IXKM2Ocxmv5u4G8ZK5WUDxqPGtdZTYeV1oc/uJP8y1Rvp41D6oOaKD3uJb0NoGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxxFTKz7ON0S0J3yjy5j5A1xTohw//+/6SoHhgRzWBy44WztaK
	9JheuQ+WSybwSMF7aZ5kL+nzznYwEz5aO6p32T1RCswGLKd9miPMpMNn7zbRJS390Oo=
X-Gm-Gg: AZFdTZda/VBvNU9BNkj8N0+4DzVYKWl+PjDejbdj22SQVgrzocyV0GOslWcUyYIg057
	9+pvIBC5IA6FMdlxet1o8esGDi+SSkN9BYjA38LutWcU9Zijd1p3026bJ9qxs/LkkYJxYwoEC90
	FYHE/pwZbach5Zc/SgllEEt8upkn9takqCrazXBBA2ilupbZ9pfhYi8QF/oApAovAwoiBQUJmxL
	eJItha2Kg8UlIppb7m1B8P8j8EmiZLwmx5AhDHQ1HLj/2nsG7Ii9u3kISMEK/W2UDFz8eBZzPZY
	2K7nel89ixE6nM2ESSneVvnN29YYAGcdQkK9ojtt1it/Zpfr+xn70qBBez88xWjp8W60SjLJxZh
	GGnp81C8419N22gTzxtqEFORFw0gwOgdBlGWRAdGWa+YvVku/LtfQwszFKffmrUokvtrIQtRfF4
	vLov4+3iNmajfq3/nd4lLBEroGCIuOE6QyOwq309VfH6MkeeH9cCUT9NN5MqhWSwcogIPySt89a
	iklKvO0app1ar+HjoycvLGn9bX/Kyu3gniRMzNNI4OrPTS+hZJIvCfFfMxgBz4wmVxkImtge6VO
	ZmnJ1lfOHoVZE952L1aDu6bu1nEvfPgwHfL8rOxQ4GlnxkhdW7PUZxvGpQo=
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr637514166b.44.1798119204996;
        Thu, 24 Dec 2026 05:33:24 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:2307:de8e:a814:88ab])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a5f292csm442500566b.31.2026.12.24.05.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:33:24 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Thu, 24 Dec 2026 14:33:18 +0100
Subject: [PATCH v3 1/5] btrfs: raid56: write all data sectors to the
 dev-replace target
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
Message-Id: <20261224-btrfs-raid56-replace-parity-v3-1-0eb557702f85@gmail.com>
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798119200; l=1892;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=nUbnWhTZgPHT6H/No/4jDNvgFPZYTkBkvnk7ozRFbcQ=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QIDmSmxO2kNykbHBFcLNzIQrN82HqUbDQAW9An+JadEHafAS3w2iFEhhj7/zRe2v7MYun6W/OSa
 EbccUpm6sJQ8=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

[PROBLEM]
Files written during a RAID56 dev-replace can be lost if another device
fails later.

[CAUSE]
A sub-stripe write calculates P/Q from all data sectors of the vertical
stripe, but sends only the new sectors to the target device:

  replace: skip a full stripe without extents
  write:   P = new data ^ old content of the source
  target:  never gets that old content, so P does not match

[FIX]
Send all data sectors that P/Q cover to the target. The RMW already has
them in memory.

The RMW cannot verify metadata or NODATASUM data. If the source has wrong
or stale content there, a sub-stripe write to another data stripe also
sends it to the target, and can overwrite a good copy.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
[ Torstein: split from one patch, one lookup for data and P/Q, new commit message ]
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/raid56.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index 60f270c3a339..2d8874a5e879 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -1448,13 +1448,11 @@ static int rmw_assemble_write_bios(struct btrfs_raid_bio *rbio,
 		if (!test_bit(sectornr, &rbio->dbitmap))
 			continue;
 
-		if (stripe < rbio->nr_data) {
-			paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 1);
-			if (paddrs == NULL)
-				continue;
-		} else {
-			paddrs = rbio_stripe_paddrs(rbio, stripe, sectornr);
-		}
+		/*
+		 * P/Q cover all data sectors of the vertical stripe, so the
+		 * target needs this one even if we got no bio for it.
+		 */
+		paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 0);
 
 		ret = rbio_add_io_paddrs(rbio, bio_list, paddrs,
 					 rbio->real_stripes,

-- 
2.53.0

