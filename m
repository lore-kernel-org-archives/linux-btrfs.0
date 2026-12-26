Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244650;
	b=lUiqqesZSRYQP2whd6R22Lxfv1QbdjHERe5F1gXFAubiFt8M4WQMsZYduUy2ZYct5kc5
	 bhpn7cpNN29avGYJjekI0x4wBzuu101RrH22DkQ4m/uCTq+D5mjgTl+APDzGWp3Jqr91M
	 6LRQk5Wf8mELjwRh+cthG9Dr/CwfgmNgxHyxpq3k5lh44zaWmAgVfIjzLnIwGB0RW04sb
	 y2JVtEYZGxRxU+zhAU/rlvSc6CgGnO034+mHuo8f4Crtnt2qGO3fH/E6GHTWqW52yTozo
	 LvK5IicGiSnK+XsG4ZZ6o3jVieSQArmAoHPtoO9pZ0dj57fU6bm98dIU+IkOg6H9/Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LWswkTuyi2dDzrhUBbuhUurM5mwYoNjFYzz9ojcAySU=;
	b=jGeK1dlmfZ3LCAFu4zjlod/8BCXyrGXq5yn+gk3hLHH0AUl/l4Xwa3zc9IrOTLDnphFZ
	 iWGn04QnZ+1W/5yK7f9bJqWgGY/oqucfmFGn8un7UI4jaIuB/AIQLeju8IqE1LArw0HU8
	 kwm3ryfZEF/nnBILVM4oCoeopJHwa/l6r/K5bvWx+/rcKQRyWHgTUPPk9jsCjf+3+pkbJ
	 Ni/q71ZRKROetuy2QGjW6oupOWiV0vwfdm9IYhoYALN4hL8SCDSwsKi2VJDPUQqEERTHN
	 NIqkY2ynbFPjUEfAdwdBI2HA1gMFXkHnhPHNIkSL/FwOZjXCXcMUGHqVFR1H0oVKQYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Op2U8zxV;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA452606A322
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 00:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA452606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Op2U8zxV
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4b28d7c729fso2046100b6e.0
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 16:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244649; x=1798849449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWswkTuyi2dDzrhUBbuhUurM5mwYoNjFYzz9ojcAySU=;
        b=Op2U8zxVTqxlFFKU6LlXZr8KCg7xQZ7NKD2LmINA3zSqYRPGfvYJgRZPim6gRhQP+Z
         n6TFXCxSLEZFJbA+Tg7jgdyv2M8d5FR8rlekeRKo8lBLDnNwQnhkXPVXW5fBnqFo06hD
         pjqQpRzecpHcWYgfG2riM5GqBKrmnrGCU7Wa/1tuaN2+NToGyHVWs0dfZmn5g271k07G
         uRgkuH7z0qAnA1LNx+yhj902mI2KJy+I6zNtjeNBOd2hbs338u6wBuHcufXi51pOPnAB
         da2kYLuN92YM0l0tBwjAMy4klHpF+MSFLOJSnOFDNrczzE9IUQ6LLsA23JYgUGmixD7y
         NkRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244649; x=1798849449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWswkTuyi2dDzrhUBbuhUurM5mwYoNjFYzz9ojcAySU=;
        b=cGJQCW4C4UEhPM543hE5u+AC5zcMLKTGT3uxTEIY2nRXDu2fwSH9NlfXnuKZSf7RSm
         KIlyedQnrtumPr1z3dFlviN7thV+ePFK2sV5jNNDzltbn+WWDC8Z9LwrYaIM0ZsAuIP7
         qLPLzo0888lxZ2ajE6YBhw4e8XZRyFYYdyKHQV3672b5Jf5PEYdc6G2Jc6oaGvvOhFJk
         hBtE7lUn7It2iIZkPLuaBIVubo7OHzktGXc/bbI10yJFFUCxd0gyY0m92ymtA500BmCl
         +s5Qhuhm7Rw+qkoNJ9rZGQslfaDOGdP4JoF5zhObTE12WLqEE/xpi99400RmpQQUlW7r
         FzZw==
X-Gm-Message-State: AB4q+uE4erhP8DPTvrtdjXEfeeW4ttBAvOUyGmTewxvJpNTmwsEijrfP
	n2FFJp6A9pwJShgn7XWJt1g0e391BIF9r/XkIxhbH8RsxmtBUionXZe7
X-Gm-Gg: AZFdTZecOrahMBmf7LWmnZSN/JsPEkStdxHjXJZGoE3RW5ayWckcTTt9I+azWHjmpfX
	uHj+zBR6ug/Vg7aIHp07bRY/w3DTsSQVwXNVXZ3pe58z2nrYv68SJBQpvu+D6S0nsdMLBMDnTTQ
	Ng7HDDEeNrlHEqsj5L4ekyOH7WW2sKVRDgWCea8ou5VnSufULhUB4FQOWPq0gWS45Nl445Y15xX
	FX0EzK/yd5FJ+A0t4+FJ2Ek5TinOCRj4xEd8gDcGB3MRANrxYbFreKdETbSdzOp0X/Fj3EE0I55
	JBsYbgY0ACkXfu4KVDSbvrLpDOkUEO+nfNcpIDFW9UVb+OFhp1fFwmkNzKhjVacdJfBvGLoRnJF
	MHg24u29sdJvFBBnGWt/UpTf8wRs+WPdut4jJvnTi49h2tgqsn43SnkQrAzSoKf04ZRjNo1dMAZ
	bkkQtSvI3GfIIHCIELxkimAKiHGOoTB0MTIn1gp5hVHajxe/VZ7CReH/qMH+04SHwV6s/K2G192
	zkMtoJZwz5lXybQb+p4Hl3NOTxeNiyqa+Crg+8v5i7FpBD2/KklxhZGOCWPhm7iatzGRlOTjzg3
	8H7pror6Cqixz/ejGiGdPKDiG3rEQpzLAItWBzLzXa49aKh0Km389mcRJPK6If8DT9Yfvs+QCe+
	tq36pvxbDjKgYKClz/WIZgl616XhmPoYeH+X35QOZxwm8MobDnYUPzeB8Bqyv5nnq/Pm0tgRDaS
	qe9zwCC7gupeR+xrrzYoDhnszfdrdb9kKEJZJLY2CB
X-Received: by 2002:a05:6808:2f18:b0:54f:c850:fa53 with SMTP id 5614622812f47-5899d7afa7emr11541599b6e.17.1798244648592;
        Fri, 25 Dec 2026 16:24:08 -0800 (PST)
Received: from starforge.tail297c8a.ts.net ([2601:801:180:e310::8e34])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589c14881c7sm8967754b6e.7.2026.12.25.16.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:24:08 -0800 (PST)
From: "Randall P. Embry" <rpembry@gmail.com>
To: dsterba@suse.com
Cc: linux-btrfs@vger.kernel.org,
	mason@kernel.org,
	brauner@kernel.org
Subject: [RFC PATCH 1/2] btrfs: avoid copying contiguous names before dir_emit()
Date: Fri, 25 Dec 2026 19:24:05 -0500
Message-ID: <20261226002406.24-2-rpembry@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226002406.24-1-rpembry@gmail.com>
References: <20261226002406.24-1-rpembry@gmail.com>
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

Commit d369f5dbc83c ("btrfs: don't buffer directory entries for actors
that don't sleep") lets btrfs_real_readdir() call an atomic actor with
the path held. It still copies each name into the per-file buffer
before the actor copies it again into the directory record.

Pass a pointer to the name in the leaf if the extent buffer has a
linear address or the name fits in one folio. Otherwise copy the name
into the existing buffer. Keep the range check and use the existing
folio helpers to account for subpage offsets.

The path keeps the leaf stable until dir_emit() returns. The actor
consumes a length-delimited, possibly unaligned name synchronously.
Actors that can sleep still get buffered entries after path release.

On an x86-64 KVM guest with 4 KiB pages and 16 KiB nodes, repeated
getdents64() scans with a 32 KiB buffer used 9.5% less CPU time per
record on 10,000 mixed names and 7.5% less on 100,000 short names.
These are median changes across ten alternating boot pairs per case.
Recursive find and ls on the kernel tree changed by less than 1%.

Hermes with OpenAI identified the extra copy and drafted the change.
OpenAI Codex refined the patch and ran follow-up tests on x86-64
and arm64.
Signed-off-by: Randall P. Embry <rpembry@gmail.com>
---
 fs/btrfs/extent_io.c | 35 +++++++++++++++++++++++++++++++++++
 fs/btrfs/extent_io.h |  2 ++
 fs/btrfs/inode.c     |  9 +++++----
 3 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 47b7d80b880e..0809015210bb 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -4495,6 +4495,41 @@ void read_extent_buffer(const struct extent_buffer *eb, void *dstv,
 	}
 }
 
+/**
+ * read_extent_buffer_view - access a range without copying if contiguous
+ * @eb:    extent buffer containing the range
+ * @dst:   scratch space of at least @len bytes
+ * @start: byte offset within @eb
+ * @len:   number of bytes to read
+ *
+ * Return a pointer into the extent buffer or copy the range into @dst
+ * and return @dst. The pointer may be unaligned. The caller must keep
+ * the extent buffer and its contents stable until done with the data.
+ */
+const void *read_extent_buffer_view(const struct extent_buffer *eb, void *dst,
+				    unsigned long start, unsigned long len)
+{
+	size_t offset;
+
+	if (check_eb_range(eb, start, len)) {
+		memset(dst, 0, len);
+		return dst;
+	}
+
+	if (eb->addr)
+		return eb->addr + start;
+
+	offset = get_eb_offset_in_folio(eb, start);
+	if (len && len <= eb->folio_size - offset) {
+		unsigned long i = get_eb_folio_index(eb, start);
+
+		return folio_address(eb->folios[i]) + offset;
+	}
+
+	read_extent_buffer(eb, dst, start, len);
+	return dst;
+}
+
 int read_extent_buffer_to_user_nofault(const struct extent_buffer *eb,
 				       void __user *dstv,
 				       unsigned long start, unsigned long len)
diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
index c55b37cb24b7..0de0568c3e95 100644
--- a/fs/btrfs/extent_io.h
+++ b/fs/btrfs/extent_io.h
@@ -364,6 +364,8 @@ int memcmp_extent_buffer(const struct extent_buffer *eb, const void *ptrv,
 void read_extent_buffer(const struct extent_buffer *eb, void *dst,
 			unsigned long start,
 			unsigned long len);
+const void *read_extent_buffer_view(const struct extent_buffer *eb, void *dst,
+				    unsigned long start, unsigned long len);
 int read_extent_buffer_to_user_nofault(const struct extent_buffer *eb,
 				       void __user *dst, unsigned long start,
 				       unsigned long len);
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9e3dea620e0c..cd158ccdcff2 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6375,13 +6375,14 @@ static int btrfs_real_readdir(struct file *file, struct dir_context *ctx)
 		name_len = btrfs_dir_name_len(leaf, di);
 		/* An actor that doesn't sleep is fine with the path held. */
 		if (ctx->atomic) {
-			name_ptr = private->filldir_buf;
-			read_extent_buffer(leaf, name_ptr,
-					   (unsigned long)(di + 1), name_len);
+			const char *name;
+
+			name = read_extent_buffer_view(leaf, private->filldir_buf,
+						       (unsigned long)(di + 1), name_len);
 			ftype = btrfs_dir_flags_to_ftype(btrfs_dir_flags(leaf, di));
 			btrfs_dir_item_key_to_cpu(leaf, di, &location);
 			ctx->pos = found_key.offset;
-			if (!dir_emit(ctx, name_ptr, name_len, location.objectid,
+			if (!dir_emit(ctx, name, name_len, location.objectid,
 				      fs_ftype_to_dtype(ftype))) {
 				btrfs_release_path(path);
 				goto nopos;

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
