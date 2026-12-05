Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796506240;
	b=DuGlyzuKYjATvE4WqPUTLDjEz0RTjO2J4498ScoXt3N6/oiG+w35r0Pnwhrg0GKhaGez
	 aU/DGi7POfV9KqXtSV2Q8Pz7jqLwGurm2RlQgXUPh0eM1cW7k5hZHMfKmvv68h5Rn6EK8
	 FGtS9RfAcvQQXCP0ZwXTLv5gumsCxjuzdQbq1tCPKR+fS7sTv7s4iiECUS6RUsH5Ffvgi
	 q8E8QoEoyD4N8iWwu7NeMspSxHUz8Yuxmv4hqurMm+OnryClv/w89VEI6BkmadM6ZTpZV
	 1/mZ8LNlOSI7OswnWvKiG0eI7+RX+VepWJILBs8DH5xpt9sdi+qOOPn6YqqT1MQeKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:Received:From:MIME-Version:
	 Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=4RxoBSjGBk6wT84xuhN77rz2GFG/YdXxpZ5+NGJ2OuU=;
	b=bnn9iAdB52hCGliEQj40n6jFQmfZF9ORhktwSDKQhLluy9UMMXJopgSIuknOVQE2KmLH
	 MblvcO6hv5hhQTgCsM1a0f5obBIo1pk6XNsDK68D/iQdYKYWjkIMkU3AdrP5FamOR1VjY
	 mugTf0EpxkOs/7R7TJzRx/VJDR7UKCPk0WZOSwwri0hxyoC2t/3s8/pkEMByVBdXG71ka
	 yCmMZVH+RGqIJTBrGL1PC/AGf5c6V5t+ev1Zf+s/WCBHZCfkAnvTzQTa1KUpfuUHxtgHj
	 1ZbAynU0GANK3XJq41vOCq1IwnH8rLj5qy1cb+YH0sFyYmMFp3niGJ7pyDoYL+d1NnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=b4qd7p39;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48239606A31F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 21:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48239606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=b4qd7p39
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5273da69b9so209534466b.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 13:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796506237; x=1797111037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4RxoBSjGBk6wT84xuhN77rz2GFG/YdXxpZ5+NGJ2OuU=;
        b=b4qd7p39ZUmjDUGI03qntgZuBkn0DiMeAFox3b+MuF0uUI8FZoR9MS+QhJPSn8x6Aq
         13eaXmFtaCTEtCzr23e7AMHqO7jvUr54EvZ6wbgJHHmbJOQZLOxTOCJZ5rC0p7s8nS75
         loHBw43zLvxs/BP3UgdxlilwkzfUqqkINDLB0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506237; x=1797111037;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4RxoBSjGBk6wT84xuhN77rz2GFG/YdXxpZ5+NGJ2OuU=;
        b=ZfB+5ReBjmyYq0DyVnCT8y2URXlE94BMsSZtnCQSMIfEYfDriQLTQWN0LrdZObd0sX
         /tfKp4WeCdr/o3asStIemznKGGP/Rq4JAPUtTg3lAQZzQYteaFa7ghDfPhoYSshrJFaF
         7gW7qduFTgQrV/NCULwcwnfsGRjNlvNgFbVJD6c+FHf/jICKKGmDbcLNK0OKa3k8Ok0g
         03PwEyDwDzUBRkFdxgA/YWtudcYmfuf2w1Nn1MTOXAH1QBFeqUZ4P7c08dWO9FAo5XdL
         wZRiD7o9UPdLOfoafdTOrT8Wo3snW2SD6M/kwat6Pc2Gi4OkShX8LwFKDXi97/MtmxFB
         eh4A==
X-Forwarded-Encrypted: i=1; AL+hErGVRAu89x3Dlc8EypSb21SISiDRQ0N5SSo4UjwUOryiUtOjIPeFyGap3VbdOHJRwlsuzjehzx6eFbzw2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9FYMfr00+YriTzSlx1/3J92cSUMgp6G8M8JVJQ5MNv+RdWI8jA
	NDcTmmMfXY4e79kHypk0mcab106jKVYyIdP0AqNqvbO0DL4pRbgMSJ1YUN4K2MLstSSmfe/mzWq
	AeFo4kZA=
X-Gm-Gg: AZFdTZfDFtkb70rhewMxicE6Nw/Mj2U+ZP4tHCrthdtQS00JDl7WUhAkTKDRHIGCArd
	90RPQpeT8w6+Yf5tLPILJxo9c/19bO/PKKjHQ6u4+rIWoyBYCRQhTzBAJPhxfulRhA4Ob0phO65
	2VkYxOwL5NNheo2tVF5sgCRFAM28Qcm/ggcEUWxm43wSXrDSdmkYSRJD+UwMt6noIbCirMrLJJc
	86gj/UciCiJXmt4MzGMNi+DasoGwgbjeiauBKKQ3vt7L02UGWgeLy4I/XcOSIyv0FuF26bjz31u
	oRVeDMsKp4F9NSW8wWt2iDctkjd3IKLa4kYmN9S6mNJSAxT9/I7y7T8XJX/JBTZeYhbjeDq3+uK
	yY3WIGOlLt0MRW5xwpaD0ex0B6WnyhR0kX81uY0dpLDPaMaIp0Xwfu52Y7WJlVayh8eu31qVsiK
	6042m+/nJcyyGp2RjNOlI63wJS9QRHdj0MxMHoZ2rD1AUBXhf8cEMqj3OENHWFFirZSzus77/Lf
	ofIuWZ2CGBTDrQ+PKBZAxeYrW4CL3ipmVAgCQWbhSkCD7TQaL16tWY1VpaIEY3IuCgq2swbopTH
	kkky/JXeA8wk/0kv/EuAvV5Wj8m4udWshqIZol/tykl6boGn75MLiGLKEM18kHRfpMi4H6urbrg
	FIw==
X-Received: by 2002:a17:907:60c9:b0:c52:5afc:7baf with SMTP id a640c23a62f3a-c5261a39498mr363368466b.7.1796506237445;
        Sat, 05 Dec 2026 13:30:37 -0800 (PST)
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com. [209.85.218.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe1bsm278995666b.50.2026.12.05.13.30.36
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 13:30:36 -0800 (PST)
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5545be0390so48464066b.2
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 13:30:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF2uZuPKMi2ythAXoftRhxJWCR6IfAO5xXX7JxyEAZLLa9KedOyLmex5LmA5YMq1oLgVZJajEHw14k3cQ==@vger.kernel.org
X-Received: by 2002:a17:907:a894:b0:c2a:34fe:ea4d with SMTP id
 a640c23a62f3a-c52622084famr370792866b.25.1796506235923; Sat, 05 Dec 2026
 13:30:35 -0800 (PST)
Received: from 425495914135 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 15:30:34 -0600
From: Linus Torvalds <torvalds@linux-foundation.org>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 15:30:34 -0600
X-Gmail-Original-Message-ID: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
X-Gm-Features: Aa3M54q1GOq4vlAIvD4w-MxmFqfRLUWPnziSswam8mLfpt3NQDfhHhgNdjw5tF8
Message-ID: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
Subject: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 5 Dec 2026 13:20:14 -0800
Subject: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root

That pre-allocation only exists because the function used GFP_ATOMIC
when inserting the xarray entry in the past due to running under the
btrfs inode_lock spinlock.  See commit 310b2f5d5a94 ("btrfs: use an
xarray to track open inodes in a root") that introduced the code.

But that spinlock was then removed in commit e2844cce75c9 ("btrfs:
remove inode_lock from struct btrfs_root and use xarray locks") and the
separate xa_reserve() call makes no sense any more.  Remove it, along
with the now pointless 'prealloc' argument.

This was found because the code got the the xa_lock spinlock twice as
much as it really needed, and it showed up in profiles.

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
---

I have not done any scientific testing of the result, but a quick
test does seem to say that spinlock contention drops with this patch
on my 32-core (64-thread) machine.

Testing was done by doing

  echo 3 > /proc/sys/vm/drop_caches

to force cold-cache behavior and then doing "git status" on the
kernel tree and doing profiles. Don't ask why I do these things.

I'm not going to claim this is worth it, and I don't really know
this code anyway, but I did the profiles, wondered why the heck
btrfs did what it did, and now that I wasted time on this, I felt
I should send out this patch.

It does seem a worthy cleanup: simpler code and (maybe) faster.

The patch seems completely obvious, but somebody who really
knows btrfs should still double-check me.

Because even CompletelyObvious(tm) can be CompleteGarbage(tm).

 fs/btrfs/inode.c | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 95c9530554d0..65e1c9cd7f2b 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -3946,7 +3946,7 @@ static int btrfs_init_file_extent_tree(struct
btrfs_inode *inode)
 	return 0;
 }

-static int btrfs_add_inode_to_root(struct btrfs_inode *inode, bool prealloc)
+static int btrfs_add_inode_to_root(struct btrfs_inode *inode)
 {
 	struct btrfs_root *root = inode->root;
 	struct btrfs_inode *existing;
@@ -3956,18 +3956,11 @@ static int btrfs_add_inode_to_root(struct
btrfs_inode *inode, bool prealloc)
 	if (inode_unhashed(&inode->vfs_inode))
 		return 0;

-	if (prealloc) {
-		ret = xa_reserve(&root->inodes, ino, GFP_NOFS);
-		if (ret)
-			return ret;
-	}
-
-	existing = xa_store(&root->inodes, ino, inode, GFP_ATOMIC);
+	existing = xa_store(&root->inodes, ino, inode, GFP_NOFS);

 	if (xa_is_err(existing)) {
 		ret = xa_err(existing);
 		ASSERT(ret != -EINVAL);
-		ASSERT(ret != -ENOMEM);
 		return ret;
 	} else if (existing) {
 		WARN_ON(!(inode_state_read_once(&existing->vfs_inode) &
(I_WILL_FREE | I_FREEING)));
@@ -4186,7 +4179,7 @@ static int btrfs_read_locked_inode(struct
btrfs_inode *inode, struct btrfs_path

 	btrfs_sync_inode_flags_to_i_flags(inode);

-	ret = btrfs_add_inode_to_root(inode, true);
+	ret = btrfs_add_inode_to_root(inode);
 	if (ret)
 		goto out;

@@ -6791,7 +6784,7 @@ int btrfs_create_new_inode(struct
btrfs_trans_handle *trans,
 		}
 	}

-	ret = btrfs_add_inode_to_root(BTRFS_I(inode), false);
+	ret = btrfs_add_inode_to_root(BTRFS_I(inode));
 	if (WARN_ON(ret)) {
 		/* Shouldn't happen, we used xa_reserve() before. */
 		btrfs_abort_transaction(trans, ret);
-- 
2.56.0.313.g975a75ca90
