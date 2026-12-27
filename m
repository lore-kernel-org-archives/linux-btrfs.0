Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390145;
	b=tnFnNA5o2CqBXBt35SA4larcCUsjhv7ZBycfSVEKfywurXHOyjJReL8dhiYrzYMkHvWQ
	 nTpxnV5aFDUcUxoFFyiu1p5GXNP9fZk7pwCzZ5NjSkmXdH47DDl+7mK2bioRIz0FyPwXC
	 4/fJ2mrqta9hqfLeX67tqNMTBR8H9aPUuggLq5gK5055i9ZLJ+N7vaKRQHXyoHZ/c5iSH
	 JIKm9M6ktVHhJthigj33gIrGKs1l/ww4iC1vZBMmRDG5Eg4GmLUj9PWwfBs8LVX++Jkan
	 Gq/ZBiQcTLmq5mcncNOSVCvIueBXbJ8pJ+hJoxXrfMn9T9x99cCt+Ps8Uy8vtR1hj+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KlnuImtKr6VA5H4GLm+pNLekXko1+cZ83eD6FuI7J0g=;
	b=K9Uz+gm7peocE4Gi/8SG2seqb20PAp1TQentyODzd+iX78FxKMQrDds+A43sS02jqpYX
	 Wi/d1mpsqWQDgVPm31ZyxiXOD7uEYj8TG10IkPGaXYZ88Zgfu5ZFW5p7NpCBcMIQvav11
	 AaRZUOBxI0g/nQpDV7anQvRGm1ih28xtTRQ2Dp7+SPeRrlE+LhEczPthHqoQv1FzmulGT
	 R+cV1Slm1CGaP1Ea+Pf4NuSR7aXnNpP5C4Q7hGFPzZ3aVdsR/J6LCHXn2EzdSFtQnDhvM
	 1pikqA9QPj2p8HkfEoNLhZQ56syCJ54fcsVuk8TOVEfD8B8P+LUW66TFrZIhgYqz9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqSTOQsU;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43D9606A31F
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqSTOQsU
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598e3634b5so792964466b.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390143; x=1798994943; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KlnuImtKr6VA5H4GLm+pNLekXko1+cZ83eD6FuI7J0g=;
        b=FqSTOQsUYHuS3un7Ou38j4e/AsOFLT3fZOB5Cxb5h6PavJutJQsX+LfouX5M+qg7ai
         S5CCifLFQZHlto5wUrbDO0AVhv1xZY1oSn+qE0RuGv7I2CtNSTcqIGd1SqyYwkVpE4ja
         sXxEVWEAzGKDbCNYMAak5Vof+1fxFYpd7ITItH1JhfUs34/zzD1YNfip9jO3TznA9Cbn
         tl3S1O35otltV8yKrTCvgIsW5T9gCx/+7wxRSeZ/rW87Q91dhvqcBFJ5oaA3tqu3YDuL
         jifdGa7Mml5nwc9aAw21DPvBzKkCoNstTAf1ppogeQdcKiAYyfFffHyVTBtviZYo7nYi
         E75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390143; x=1798994943;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KlnuImtKr6VA5H4GLm+pNLekXko1+cZ83eD6FuI7J0g=;
        b=p/KNJ3pdEAB4KZYJySe2xE4ql6OQg/J5HXtAOZEyLDh/ANL/V41g6Dc/rEIG8/W5r+
         zXO6B4jaOWlAjeRB+zc5Z61eYIwzwyFFk980CzHQKqKf/vP2c+YZ/z5T8+nGio/Qk+fB
         XjYLBgRwl7IZIMrt18WtaT9eK46hH43qvaE3XwVPJd5B3Lwmz3LIYAu++jZOO6THFK75
         sztDznalLfKM54NIOYMc+2RAiD5e39Qm4Q/fOoZsxjkhifp2Lo3VQDXy/0EinxzoiSMA
         ChjDhgdbsZtVBqP28uhq+IJCZHUwSliSCJCiHma02mseuiUrusGF4VSsIBt8mYGYliTk
         bxRw==
X-Forwarded-Encrypted: i=1; AL+hErF0kYwZtyN4DIIDLjM0Cph2o5THrF4oWjQLqHeSHTJspa4n6mLBtGxORQCGGmqXwQUHyhIz+etyuXLlSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGclkXP+Qg2B9DdjOn18Ub+iCROVmecj7xGQmyvVQVNwqXwl+EF
	eTFMnBC2aLB41R11xhJPWjli/sfIv5mqsHKzzZyZv2aWtcB+IXbr9la0gHzmw1q84WE=
X-Gm-Gg: AZFdTZf9Bm9bpmsi0B99zE0vNcfcwHXkfq8farXOmuQ72MVoJR8y7pCSZrJmb1aEEIj
	PqECvyJfoqql/0HUFEyOt7q/9T5iHjpmr7PG7eRBxIlqwjbZ+FdcnlgpcXMtwJon01gSRpKLNkc
	9Gguy0J489sOHrxrvQq9ZrL7kEOxIEmezrWHdUAzpHxz8FeUSopOX1YTuUmaiEQBN0fo64VOCKM
	/p7qrawoHJfjZT5gCd1Byk5gN5t9GGtwAh+bXzIGI49befgRlCLbMAUzqbQs0C+5WdUy+HTRhzt
	vKjI5dP7G5PqJuPJ2jDD+X4YODF4UjRBlemjD94pt7u/VdwWA9bcLa2pg9BnHhvp1dVp6V0LygV
	12CxwXDdcbrBeL9iDXjHszvYNpM4hreB4s0vq8lx++dPkeY/ohjPOBHMe2yGrxpVQN6YDFRKSRp
	xzTsSVStr2DdAholcLy8fdTxJQOmAdBs/dr037UDYFwtFrYquq8pkEuk32QzIQwhodMa5ZT77MT
	chazP25dwi8xMgkMlUHDTbCJezEOyBWaPI8yMMC7DFMRBCmJaBFsCWXn2VGKkvmpdwhhsCvuESl
	GIjyYyY6FUEBMP9SAPpxVcOp4sTBFYcXwd4sWrQfCGHKDKNEDS7ltOCjznmx
X-Received: by 2002:a17:906:4fc7:b0:c59:9595:c848 with SMTP id a640c23a62f3a-c59ea7f883cmr1115179866b.17.1798390142915;
        Sun, 27 Dec 2026 08:49:02 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:ead0:13d8:8ba9:8075])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm708071366b.58.2026.12.27.08.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:49:00 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Sun, 27 Dec 2026 17:48:41 +0100
Subject: [PATCH v4 2/7] btrfs: raid56: write all data sectors to the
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
Message-Id: <20261227-btrfs-raid56-replace-parity-v4-2-223b14e5e1eb@gmail.com>
References: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
In-Reply-To: <20261227-btrfs-raid56-replace-parity-v4-0-223b14e5e1eb@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>, 
 linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798390133; l=3189;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=p/dUVOEnHHsp46D9+6iyFP+a4ELLVMw9IrPYw+h+euU=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QEozJYEemy1A7DR9r0cKL7C1vkAjxJbOxqSVIbrrBQCoYDpOYK5+UQ0oq3xGcnwPY798LyBCHID
 tdVMr8BoBug4=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

From: Christoph Berliner <caberliner@gmail.com>

A file written during a RAID56 dev-replace can be lost if another device
fails later.

A sub-stripe write calculates P/Q from all data sectors of the vertical
stripe, but writes only the new sectors to the target. A sector without
an extent still has old data on the source, and replace does not copy it.

For example, data stripe 1 is on the replaced device, and both data
stripes have 0xff from deleted files. Then 0x5d is written to data
stripe 0 during the replace:

                         before   after
  data stripe 0   devA   0xff     0x5d   <- new write
  data stripe 1   devB   0xff     0xff   <- replace source
  parity          devC   0x00     0xa2   <- 0x5d ^ 0xff
  replace target  devT   0x00     0x00   <- never gets 0xff

After the replace devA is missing, rebuild:

  data stripe 0   devA   0xa2            <- 0xa2 ^ 0x00, csum error
  data stripe 1   devT   0x00
  parity          devC   0xa2

The last command of this script fails with EIO:

  #!/bin/bash
  # $1-$3: RAID5, $4: replace target, all blank
  wr() { xfs_io -f -c "pwrite -q -S $2 0 $3" -c fsync /mnt/$1; }

  mkfs.btrfs -q -f -d raid5 -m raid1 $1 $2 $3
  mount $1 /mnt
  wr keep 0x11 128k               # fill one full stripe
  wr old0 0xff 64k                # data stripe 0, on $1
  wr old1 0xff 64k                # data stripe 1, on $2
  xfs_io -f -c "falloc 0 4g" /mnt/big     # keeps the replace busy
  sync
  rm /mnt/old*
  sync
  btrfs replace start -B $2 $4 /mnt &
  sleep 1
  wr new 0x5d 64k                 # data stripe 0
  wait
  umount /mnt
  wipefs -q -a $1
  btrfs device scan --forget
  btrfs device scan > /dev/null
  mount -o degraded,ro $4 /mnt
  od -t x1 /mnt/new

Send all data sectors that P/Q cover to the target. The RMW already has
them in memory.

The RMW cannot verify metadata or NODATASUM data. If the source has wrong
or stale content there, for example after a failed write, a sub-stripe
write to another data stripe also sends it to the target, and can
overwrite a good copy.

Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 fs/btrfs/raid56.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
index d32731d2e434..9c4e935c362a 100644
--- a/fs/btrfs/raid56.c
+++ b/fs/btrfs/raid56.c
@@ -1451,13 +1451,14 @@ static int rmw_assemble_write_bios(struct btrfs_raid_bio *rbio,
 		if (!test_bit(sectornr, &rbio->dbitmap))
 			continue;
 
-		if (stripe < rbio->nr_data) {
-			paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 1);
-			if (paddrs == NULL)
-				continue;
-		} else {
+		/*
+		 * P/Q cover all data sectors of the vertical stripe, so the
+		 * target needs this one even if we got no bio for it.
+		 */
+		if (stripe < rbio->nr_data)
+			paddrs = sector_paddrs_in_rbio(rbio, stripe, sectornr, 0);
+		else
 			paddrs = rbio_stripe_paddrs(rbio, stripe, sectornr);
-		}
 
 		ret = rbio_add_io_paddrs(rbio, bio_list, paddrs,
 					 rbio->real_stripes,

-- 
2.53.0

