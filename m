Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513216;
	b=hbtKZVOZpPeVR1djx95a/EU7BFQv6C6Gb8cS8qKEc/umzvHSP6AvzPZOIsG62VgHF05J
	 YKtEQW4yZqxZzEKgDrWaC4Mv4i9k+wK6wjsFeB9vJfMytjSaoUJfWwH9NhMljZAuyJ8kc
	 k2lIG9C3tWDHc96Cl6CBeL5cLihmNw3kw6geLlVFWWmCvz4E5txsEhOc3xoXCKVHEv63f
	 8Dt6F0ul4J1QlWsCe4mhuriVcdB4V2LddT+mM3nd9z5/sDfElxqGLV+BEnL9AgzJ01uoT
	 mtYAid5f70pa/E/56ChgPIsbOjUvIaZZKiqXFGenVdueyQCkA3OeXIA8e/Etp4LPPmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=j1UINC44w/lbOyXFtzJq2ynCdQBc5+fhe6v95nM/5QE=;
	b=FHGtujaPE7M3jAnu/G5VueqtFaJEYA4+9egDbfGV71niC6w8t3UGno7gNYgd6/Km9ntg
	 smiGx95TsnctVo/MUJJ0gJnKvDefsY0MRwpyX6JINse9eGxFxhhvkfSjjNHPp4sBpvkAG
	 UDFDaFq61S25nmprJIYQ0fdZqIn4G+VUokMMKvQre75RmiE/tvKe2lFjdRLL3sN0HV/k8
	 aj25H1bRNafe9vYoGnqIEK3yg67Rd8u4HJrWxMuyrAZ/7+G2uHmeJxKPuTPakhH6TDa2j
	 hsoGk5fmkk/uXT7FsWLZZBX8PRn0XL4tBpG0RlcO2w5Skb42QpxFhr6vNqc9P6GKDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OMOMakdn;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE24606A33B
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 23:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE24606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OMOMakdn
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5255770bf8so389256066b.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 15:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796513213; x=1797118013; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1UINC44w/lbOyXFtzJq2ynCdQBc5+fhe6v95nM/5QE=;
        b=OMOMakdndME34loumiHpiZevpSeuiO47nFm2ONfGB5RUuDRLtAuq6hfojtxmbaVwOz
         SYsafoeQOQ0C9LKIaAcxiDX9nMnWnCDgLQE6vn5NEFfQAZ3hwPHRcILqNXz32e2Uf95D
         ML2Vns1W04EMM1Dwx/kSgd512n+7G+Sn7hd0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513213; x=1797118013;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1UINC44w/lbOyXFtzJq2ynCdQBc5+fhe6v95nM/5QE=;
        b=n5XG3hqPI5W84K0T9ErHUpcC/8dKFMCgD0RENS12v3IEDxWwuKGb9V4dhnNkiyIezZ
         cu+Xq4gBxTvkjiIgMK3TDuBGKM9Mjou/O021iWoo/djZJSlL7aUQv//LtRRUCGgkg0U0
         lDASG9uzFCqk/TjK8ovRH7+s5cFGheIVVARsueoysJ6n2GlavRVaIpRLqHNHNmNUod9g
         q0GFd5nZDUHz5vDCY5MSgVeWidckCKXjz7Wn7dv8x0yN7+EZN8HwFKE9kWZnTLpIMPtR
         nWQ513z0NSTe6IdO5KIw/+Nu/4yQpu3pgpJRny2OD6ONGExRbYbGfvwmiytTBlo/5aNk
         epGA==
X-Forwarded-Encrypted: i=1; AL+hErGeivCpAhTQxkoG34DaqZcwu0wjVNqst/ZYdZ1foRvMEcdtJpV6pPrIpcej5V1BfGFrtPQEf/1oT2Xz+Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8RXgdh6E5VK8afvAJMQPuv8wlOZ/mmJ+YelTsQ2zdbHMyiM9FE
	q9VnPx1LLOPgV9Z3EmBBnt5mnMzPg0z9wQuGiHvz5J8S22gqhvvC3jJWFYneQKKmUM1pybVBrgk
	1ymafyDk=
X-Gm-Gg: AZFdTZexZVxBf4GJpwjqiqdt+1w3DLgN+G+AzaYalFaqdvLi5xDBaFRhnCg3cB6Y1tM
	oysdLQt9xlwaXJaRHj+7t9Arn1IbBLLDLLw1iHWZ0sG2dyvbxd9gMCSjkm8Zg4JFwrvk12xnut/
	EFy7lwywZpJUr0fKz9hVO5nxz1bf3i/sc927PohjgYI4uCKO5+yWzc+VyaQWFwVq/wCs5BhwdqI
	1EAz7+pqiZiO7o5UIs1VPpzfuHoemKzXUbQOUu+pfcUKgytvCd8pbNSlIHjMlb+JZJsDSAZYZFX
	lTfmjLRTQo9y1xsoGG32IrRuPJgA/nS7JerwNuDuu+Zzno8gnaojstvZVbtFgbxkbSCBCSWW6j2
	IX5smQx72RMz5ff+0CPVbYHgv5oB6vsrLgVjvk0n4y5tgj2eqpyO8oU5WFHt8/67iXv/DxGWdr8
	QpnDZ2neqE+N5Yzo0+eEbn4dsa/N7ca2tHxqPnUyfE0nsw8GmHo4rAAombqquzUkbyJo2zETweV
	5OYK6jqcogkGucXQQmAHd+l5BZPV1MGbitt1BDHfvpuqxgP18b+qx2CjJs0wIjATuBiSXo0Rv+d
	xezJ88Y43+DnBcpx8POmbQyRWnmzzRUpk9lFJadibPatMDnGoNHfK4gLxeYipdNT+W0MarYifHE
	OKw==
X-Received: by 2002:a17:906:7953:b0:c55:47e4:6873 with SMTP id a640c23a62f3a-c5547e46ecbmr72754466b.13.1796513213526;
        Sat, 05 Dec 2026 15:26:53 -0800 (PST)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com. [209.85.218.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3ffe0dsm286790066b.51.2026.12.05.15.26.52
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:26:53 -0800 (PST)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c54840de9ddso112394066b.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 15:26:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEnPJ8BTe+Rnl1K9FlHzbWPwoKtCLBOuL9zSKFfIdozuGcnivcxUbTA+Te+0/Kc9YhBJgOqKeeAtFbPpA==@vger.kernel.org
X-Received: by 2002:a17:906:7312:b0:c52:5ee1:f2c with SMTP id
 a640c23a62f3a-c525ee11420mr416692166b.26.1796513212795; Sat, 05 Dec 2026
 15:26:52 -0800 (PST)
Received: from 425495914135 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 17:26:51 -0600
From: Linus Torvalds <torvalds@linux-foundation.org>
In-Reply-To: <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com> <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
 <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 17:26:51 -0600
X-Gmail-Original-Message-ID: <CAHk-=wjm7K060OUBcTW15043NoOA58R0MTcupNDwnNo_k-xswA@mail.gmail.com>
X-Gm-Features: Aa3M54r6O4eO_qRLzfTtVnMxGIO2IMTs0ME1y9cOwEF0TGIvjQEKeaQ4Z4jOt74
Message-ID: <CAHk-=wjm7K060OUBcTW15043NoOA58R0MTcupNDwnNo_k-xswA@mail.gmail.com>
Subject: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs <linux-btrfs@vger.kernel.org>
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

Ok, sending this out as base64-encoded certainly seemed to work, and
lore is happy with it. But it makes it a completely unreadable mess
for any human dealing with raw mailboxes.

And some testing seems to have figured this out: gmail does not
honor RFC3676, and thinks that text/plain is reflowed by default.

But saying "format=fixed" - which is the actual *real* default by
the standard - does seem to make gmail finally get it right in some
limited testing.

So maybe this works. And maybe somebody inside gmail should be
reading some actual SMTP standards instead of chewing on those
interesting-tasting mushrooms.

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
