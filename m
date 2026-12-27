Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398701;
	b=coxzseK2SZkOmGUwRdyt3JusG+i1Q94Ps3eDk5CGF4QHCzYAO0EtinjKX/gUSR3zUVDX
	 xKEoWm5/ncQK4xy+TSfMZjvxpm6h/Kc+FuHZT6+XU1hexNvlmdkS0CsSzfIi/Sv87pYVn
	 aQpcTLYOfSeHmis/RYTy481KEyCrL+iQ+ppJ8ia/qGviHh5g/Dr5npiWHbFSOnQx8u14d
	 Yv3OrFcxdoEX0L04O4L3HzJQ9qVokca7UGU3UkX5FUgDfxL9sZBiX/Jwim1aWGjcpi+Nu
	 5EQtAnvdDS65jRAhbROJwwA1SJz3zs15Qm7Hq2bxGONbIju5Yz/+lIM46xNtJsMPhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1pi2V+niWHHX3hB60T5HPz44lhLRIwRdqIfkmt+M0Pw=;
	b=DYw7zBuwitrvGGp/CKllsbJTT3apMlHC29iYgFXDgs91WZcmAtP0LS2JkTTV9uRAmvv0
	 zPIWG3H9K5l/EHTqWc1eOYBfN+luwViMtT+IEwmuelOzeyyboYJ3mPmd/6KaUnti1Ufkx
	 1cBX9zPBcr2md8+LZJDo0/CrrHJtAqTZ/uPbBaOhJ+znPLGsC9UYzP16qWSdT7ASmaSCC
	 HCppjMEigiUgjMQRlmiwmOazSjwKydaIWksbE65miH6HnATdWxO9gLIvifd5hpg7m52Ep
	 i6bKhmGOogi/99TmF5BL2Vrir0juZGZwomkrcb1TCz+vUc1VEk8PHMAv8+z3vR78WQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Th0SepQK;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E63606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 19:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Th0SepQK
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso39856305e9.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 11:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798398699; x=1799003499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pi2V+niWHHX3hB60T5HPz44lhLRIwRdqIfkmt+M0Pw=;
        b=Th0SepQKBBOE7plG9tLdpEHvAfwqRaB21bSBCSc4OZjQwt9N2qaVAauiZXQA55KsMT
         324aQl1YiKSr5+xP45b8eyEAKm6Ptj+lq2Za/WBwyItUl4ECHQc0cm97qKWhYvtWTM0o
         HtlXojVHfpljKupZUPF7mE9xcZfyJ0RJA75+K7kiwgyxsdmqb3bHw76we9XLUSu7i2zX
         U3bzPrN6B7qOY6kN2wM3x8lR9hZ5kRLkWetoGhSKHJk/MG2zskBnjYJm9XvaAGK2yaUs
         ASEVeEiTm30kSVruF/rx3OHLPzejoGjdVCP6Sw/02HfbzqVvBnDTScJsFcWYEF3EKylV
         8uig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398699; x=1799003499;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pi2V+niWHHX3hB60T5HPz44lhLRIwRdqIfkmt+M0Pw=;
        b=bUEQ85+lYk8WFx6vyYZIu15AxNHq9smNaF03lXbrwuIRj4UbwZWYTv5Ajvy1wcky/n
         dHB/7y1raHy/YXeMFTepqlGNpONvIhbVz1SKtdNgEU02QbPjmbNjdXNf9eQcxY7Dstvh
         Ud/hQFlchWA356lUnvBqnM5ufpy4YyfJHiFi11nYN8xgQwVo9pOSFLVoTTnZ4isSMUnX
         rueS5XoiFC0SEK31lkhyb2KI+gP0IvABiIro42WJBrF0adkMf8Kh9l3XbZ1TvX8T24Nc
         D2+iv/+qUlU18nJ5eIA9Iq8jfAfhuzhcDLrB/IiT5nqLYvo6CHed8GkFn7XHHbCslNj/
         1Gng==
X-Gm-Message-State: AB4q+uEslIB8iRwEXsHFJ0KYeKDnIiyZ/N+d63gK/f0d1Igxw95R9q02
	bDnQXvP1vboKJ+TnhEY2hFNguCIErqcREVInJbA+4tVKx11Dxtrzdwtx9PeNShXB
X-Gm-Gg: AZFdTZdwCObA5NtlxR2KzK0YJCEQQD7bsQs0Y5fMV813Rf0JuRwsIel6EwNMTKGjimo
	MjXdEB9dS8Cufpqyhwrpz9shjN46FtYg5XwB+P7S2r9YuOoXZGLUz+GaJgO/dJcwQt8jDR2KEiz
	cYFzyWusfWLDgAnav+yvnjziobRCk+8ModfNjP/VcybmCzWaakukscyRplU1xG67hysatkqWW46
	hKDPKUbPDMCdGMVuACtvbNEAj6GF/Oiu4cVMze4zTx0c6SXHV3bgziDn0WG3vedGePtsRzjpCg+
	be0cScncKzJzOLMqwVOfzcEhWCRUTF7pOZYZMPLbVvBKCVjZ04EuT1PzGjw/uPeEyrqwo3x5dXH
	EPgOSqSDqANvNTrqcsErNlF6W6BvNTuJ7mN7QdWOJRAmZdlQSpdS/gx49Wvbzm8ZTfx+fBMtKHK
	z4ByWoiVke1hdpFIEUQtPkL6c+ywPPyj+41NnIC7ci7XH0SNJnZ3afviRxlzD4tNIFS0YaGrqk0
	TDqqhSSMq3lknahKi/tdSjj7abREMZKv3V4uh00PZjvJMSwhs7n35Wm0vnt2rjEiSFkNW9v2XUT
	PW4/Js07mhu6BEFPaEmyiVLPekvh9zGKnBCh5nAjzlAGbA4lL+CLab7LFnufTOSP8dkAXBRD6Ib
	J2xayPeY94Yki6IyGZ7bztxP5di3BEuLdrYccnXnB/w==
X-Received: by 2002:a05:600c:a305:b0:4bf:3357:2ee0 with SMTP id 5b1f17b1804b1-4bf3357305dmr29743075e9.10.1798398698800;
        Sun, 27 Dec 2026 11:11:38 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db03:7f00:7b7f:4296:1316:98c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm40067248f8f.34.2026.12.27.11.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:11:38 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH] btrfs: reset cached bitmap state when rebuilding the free space tree
Date: Sun, 27 Dec 2026 20:11:37 +0100
Message-ID: <20261227191137.1745167-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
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

When the free space tree is rebuilt, clear_free_space_tree() deletes all
items and populate_free_space_tree() adds a new free space info item
without the BTRFS_FREE_SPACE_USING_BITMAPS flag and without any bitmap
items. But using_free_space_bitmaps_cached stays set. If the block group
used bitmaps before, using_bitmaps() still returns true and
modify_free_space_bitmap() treats the 8 byte info item as a bitmap that
covers the whole block group.

With CONFIG_BTRFS_ASSERT this triggers the assertion on the key type in
free_space_modify_bits(). Without it, the bits are written over the info
item. The rebuild then either fails and aborts the transaction, or it
accesses memory beyond the end of the leaf and crashes.

The state is cached when the rebuild runs on a remount from read-only to
read-write with clear_cache, or on a mount with clear_cache that replayed
a log tree before. For example:

  mkfs.btrfs -f $dev
  mount $dev $mnt
  for ((i = 0; i < 4000; i++)); do
          head -c 4096 /dev/zero > $mnt/$i
  done
  sync
  rm $mnt/*[02468]
  sync
  mount -o remount,ro $mnt
  mount -o remount,rw,clear_cache,space_cache=v2 $dev $mnt

Fix it by resetting using_free_space_bitmaps_cached in
populate_free_space_tree(), so that using_bitmaps() reads the new info
item.

Reported-by: syzbot+2b448e5301f0d29f3d39@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/linux-btrfs/691b2afb.a70a0220.f6df1.000f.GAE@google.com/
Fixes: 2abd9e1c58d4 ("btrfs: cache if we are using free space bitmaps for a block group")
CC: stable@vger.kernel.org # 6.17+
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
---
 fs/btrfs/free-space-tree.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/btrfs/free-space-tree.c b/fs/btrfs/free-space-tree.c
index 1b5e3d5e8fe..16eba4a7ef8 100644
--- a/fs/btrfs/free-space-tree.c
+++ b/fs/btrfs/free-space-tree.c
@@ -1093,6 +1093,9 @@ static int populate_free_space_tree(struct btrfs_trans_handle *trans,
 
 	mutex_lock(&block_group->free_space_lock);
 
+	/* The block group may have used bitmaps before the tree was cleared. */
+	block_group->using_free_space_bitmaps_cached = false;
+
 	/*
 	 * Iterate through all of the extent and metadata items in this block
 	 * group, adding the free space between them and the free space at the

base-commit: 754436863abe146dd852b2fa22f12df71b07a09a
-- 
2.98.0

