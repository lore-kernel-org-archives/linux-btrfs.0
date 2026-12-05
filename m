Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510818;
	b=kpPZXlhVLUMIfqoP6C9ns5Qdku7UyAAvB5k8UO3qWjxHxT059yCoaAhTN2NrykTbh21s
	 xybZERnHL49TNwf+YJJbZg8mhQUxX3cWTaZTK5OEiEsy1oSQy/B/8NwMIlbK3h/qvZI+h
	 ODFcxKIFz20gU7D4YAuKJuzZoO9gj1r6tvd7okg9I3T7gfgrEwszy6+EzPfLS0v3348AC
	 5bZGhFHlOHykAel8oT7xWSDAQ/ZhE1hXdlKxDBnqV/RadXlwqaJZO4fKvgU6GIXSnFhou
	 CYpDpA79js6DZmT21y8z9mUmwHXWC7C0NJNfSrOkgfMWBLgD11FuxUTIfewngF2xy+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=dRPb3tfIg+JVNPM+Pvm1T3mSqlGhsboKx0CxP4rpQwI=;
	b=5tN6rpy9Q59lWk9/GdSDxKJgbFGsnXa2uEMFZbVkB2+zBziMyH2HdlyTY/hXrEpfcMiy
	 D+rSnPYc+fpt2ftNfcXXNZ9geAMVuGo9paCZVlkc4kYI7O3UiYYu43f8CcQ2k817z0cRc
	 YqCiK/4afVk0W4MK+RuFOHX3GI47+/Gd24EYbXoJIKmokJyMJ1I+Bwe8JFf74Te2pBPpz
	 21o0SdFuXWm4GsnNpXI50ixUc31NAH7A+naXKcOxababhCk5xQq5iuMa1u0gnvmCSfe+b
	 HMPqh075vz7t2CxkSVV15hzR4MvP5hogyNZAdoVDjHAhXXOH7ePgnEiztdBe6lTLHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=a0kxAya8;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD46C606A31F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 22:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD46C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=a0kxAya8
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c553fbacdfbso49172666b.3
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 14:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796510816; x=1797115616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dRPb3tfIg+JVNPM+Pvm1T3mSqlGhsboKx0CxP4rpQwI=;
        b=a0kxAya8kX5Ax6c1bgyeh/P4nubWu5+VMKACHJQVVr8r9DpSXflwAime70cUe4iW6S
         WpZi6SFO5GT3MwYXAsCIeXSxfQF80GOBxjgWHcNtPtvdjbQx8Eu/y2caU5SyEjMhoQRQ
         We3QbiwWq4QAjB4vkm8I/NIJ+57tmtbLQmNnE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510816; x=1797115616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRPb3tfIg+JVNPM+Pvm1T3mSqlGhsboKx0CxP4rpQwI=;
        b=TdDLZvnMamCyrjoaaLMqbhKbeJ+qpKeUlVqqHn5n9rkHoliyPEw9OCJkKX6Bh2ypf6
         oXUQDpzHU1LqRmfuTpDPVOClnR7HmStgJLyIL4/Dkz3Vcrvp+0aBJKr8pnrtqmtX4C+N
         xrfKKezRxj+kJLVE/tuTAdjbWDOEwQP6fdNdcT5BHIWLpuYaURYKHfHFhA5XFKPJVVJP
         xHmoZxjtev5LmYsLhhLrPLo30+GQcR3L/doDKKXw9AbcQg/LtD51RMxljMeqysMGFOey
         htURMpq9bLY8Uqs3KjLkLqf7kOVPT7gD9rNoK/w8hWsIOmMf1L/vIh23JQetEaHumlmk
         wbiQ==
X-Forwarded-Encrypted: i=1; AL+hErH+KW1kw4jXh27HKEv4tgHDrcsEQlW92nUfpzQakz0dWbJN0eycrL/aPCLNLU95O+UbhJjAfLAPOa4r4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GEF6V4R1h4AsNxvDkl4Bu7fIsiSshV8Lefd10crVXql2OjxIH
	eetRxsDSMN5CUq9qX/O2bE02DcdoFbg+eUnqVFs1CA7o3ybxz4/B8amiALF9rSOOtPmywaopPYU
	xe2RZQdg=
X-Gm-Gg: AZFdTZcVquXh41lTYjETUhyEKl3K8emIfgBvTu6Vno2Lum4agDoA4wILq98y4tByp3K
	2g/q2DtE9H04gVfvLyyqjGTqwHNTzHvu/cwbaH5QFvtWMWcW8CjsXUmpNM+GD0wLVbR0Yu6N+Ht
	GYbtByM5/hWwqyjLizqx4in6L2/xZNkIXPXosXzIaExqQNx6LixkfcxO26aM0oJgcHc4v4a0ar4
	0EQpPTIfK/B1YYpj91S/1bqy/3UykhelF5LO3DYBNQBTNqS+pXQabJrzGg3qHozJfGIG1bYJeO1
	aQkQaEok9/5lRl7XGl7s2C9zuirFzC3nVXGUjSuT5Ux6b41GhDeOZGlar+1UGwLVaZKN3v085qH
	dhNS71HPrQTwXaeZJyanglOK5NjbuDX54pL3WKhcaa+P/Bu6AcsT5A0dTap55gKOiapA0gjLSV6
	a3kLI+/i2HxASfjfAZRILwRnn6zwqii07rCpQflrHR9O+hbY53hQT/zl44L5Ft5Vs7G6rP+SGOD
	tvKRSMSZAH2UwJdju35ShHGW2cpbAmqyXJ0XfxATpvjYBjHWcarmCCP1eP4O4iA8ihstaeTqJIs
	ruxvlyeeXimwdQ0d6mAeRICUxsBN9DAvXpnwbYzGTX0y7+j5/yyfucdSUpkQzn3BuZVlILWq6p8
	Jrg==
X-Received: by 2002:a17:907:a0c9:b0:c52:4b0a:bd26 with SMTP id a640c23a62f3a-c52624adb7cmr389577266b.43.1796510816051;
        Sat, 05 Dec 2026 14:46:56 -0800 (PST)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com. [209.85.208.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380acfsm287257066b.27.2026.12.05.14.46.55
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 14:46:55 -0800 (PST)
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2713085a12.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 14:46:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFyKgcFZE6wpO04yejWfDSQwApOnzkH6BjTx0AWpgbXTDfZ57WO266sawozudbLapLsbGJulQ0oecGObg==@vger.kernel.org
X-Received: by 2002:a05:6402:1e90:b0:6b6:8ed8:765a with SMTP id
 4fb4d7f45d1cf-6bcc1f2add7mr3636720a12.38.1796510815370; Sat, 05 Dec 2026
 14:46:55 -0800 (PST)
Received: from 425495914135 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 16:46:53 -0600
From: Linus Torvalds <torvalds@linux-foundation.org>
In-Reply-To: <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com> <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 16:46:53 -0600
X-Gmail-Original-Message-ID: <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
X-Gm-Features: Aa3M54rTFfch3H_Kv5FdpCRhJcKOtSBhNCWEzIvPZ7cYwLFnyMPjuEXd74NxtgU
Message-ID: <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
Subject: Re: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 5 Dec 2026 at 14:22, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> I will explore. I can send using b4 and the kernel.org address, but I
> thought I had finally figured out how to get around the gmail
> braindamages.

So it turns out that it really looks my message went out properly as
'quoted-printable' to gmailapi.

And then when gmailapi relayed the message through smtp.gmail.com, the
evil and incompetent outbound MIME canonicalizer at gmail decoded that
quoted-printable message, saw that the decoded patch was 100% 7-bit
ASCII, and decided to strip it and send it as plain text again.

Never mind that that also messed up the line endings.

The solution may be to be to add some helpful instructions in Finnish
to the outbound email to let gmail know the errors of its ways.

Does this finally come through cleanly? Maybe we were just always
wrong: the lingua franca of the internet really should be Finnish.

            Linus

--
From 1dba727dce7726c31f96d39c227835bf9ff46c72 Mon Sep 17 00:00:00 2001
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 5 Dec 2026 13:20:14 -0800
Subject: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_roo=
t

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

-static int btrfs_add_inode_to_root(struct btrfs_inode *inode, bool preallo=
c)
+static int btrfs_add_inode_to_root(struct btrfs_inode *inode)
 {
 	struct btrfs_root *root =3D inode->root;
 	struct btrfs_inode *existing;
@@ -3956,18 +3956,11 @@ static int btrfs_add_inode_to_root(struct
btrfs_inode *inode, bool prealloc)
 	if (inode_unhashed(&inode->vfs_inode))
 		return 0;

-	if (prealloc) {
-		ret =3D xa_reserve(&root->inodes, ino, GFP_NOFS);
-		if (ret)
-			return ret;
-	}
-
-	existing =3D xa_store(&root->inodes, ino, inode, GFP_ATOMIC);
+	existing =3D xa_store(&root->inodes, ino, inode, GFP_NOFS);

 	if (xa_is_err(existing)) {
 		ret =3D xa_err(existing);
 		ASSERT(ret !=3D -EINVAL);
-		ASSERT(ret !=3D -ENOMEM);
 		return ret;
 	} else if (existing) {
 		WARN_ON(!(inode_state_read_once(&existing->vfs_inode) &
(I_WILL_FREE | I_FREEING)));
@@ -4186,7 +4179,7 @@ static int btrfs_read_locked_inode(struct
btrfs_inode *inode, struct btrfs_path

 	btrfs_sync_inode_flags_to_i_flags(inode);

-	ret =3D btrfs_add_inode_to_root(inode, true);
+	ret =3D btrfs_add_inode_to_root(inode);
 	if (ret)
 		goto out;

@@ -6791,7 +6784,7 @@ int btrfs_create_new_inode(struct
btrfs_trans_handle *trans,
 		}
 	}

-	ret =3D btrfs_add_inode_to_root(BTRFS_I(inode), false);
+	ret =3D btrfs_add_inode_to_root(BTRFS_I(inode));
 	if (WARN_ON(ret)) {
 		/* Shouldn't happen, we used xa_reserve() before. */
 		btrfs_abort_transaction(trans, ret);
--=20
2.56.0.313.g975a75ca90
Perkele, gmail, =C3=A4l=C3=A4 usko ett=C3=A4 t=C3=A4m=C3=A4 on US-ASCII'ta
