Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497432;
	b=eNUuEesqUvzcTWDovM1i9MSQJDxst3vIt2LUbF606Y+/A+04S+AM+YyRYzLW5xOrzmr4
	 1yGQxdVrBz66gwwQY7BIfnD4HY3zUmge52LaWMc/W6Al31dgTPwULnfyiYSq3ZslWFM4z
	 Fs3eCbOphdGaXwYVWjpgPdBKFXnuDUiTbPqJ9qJsNuZqcsboIHWxg5CathXa8UIvEhh57
	 /21p/4I4/KJtfDGZV0NF5YiZF9ZPvTYxTizpvUbytnOKYMcqmWMI11gptpJIBaCOnfXNh
	 GAkiGnScPWOrR2nuColbju1+uIOuRDHhX80XZTCh/iD6UxHwpSHthCyoE9zJeZl8N0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oqPIJdNfAuD4ncCwBcLHhJX5WbOz4g4Z41+8+rGjSKk=;
	b=qli4Q7BQAiJ97AuM+DiXELDroUNq+Pb79emu65oWYIFzY3Um6+TcYBiKXQivT5CUyunQ
	 0sOV/FbQ1+CNd22kIVq8hdrULfy6oOqFSGxc4R9sh3qZqsYN38Jo7zePVZ/fLCULOfp4r
	 T6Oku0Gj97vGyU0CoQS1e+xUpPuseYeH/QGP4TvOaie5SH06LQoq1mE8Uef5x1IT/IpyL
	 ByTinTmOjQuYJmzZ4sSRa+6PAZsqiPIs1K0Rc6forIxAMgX45ZTvtaIovfaoUXoRtHSTc
	 WmRqohQ4I3OVOPaDWOdYIh1Ge9zlGrImq8y3WCRzdcDH/X9C0mp4gLB9dlJ3kIU6Ltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCO35AjH;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F93D606A681
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 08:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F93D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCO35AjH
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2af4c8d00so798741c88.0
        for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 00:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797497431; x=1798102231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqPIJdNfAuD4ncCwBcLHhJX5WbOz4g4Z41+8+rGjSKk=;
        b=FCO35AjHeWf52yJSG1o0FtrjzxCjPVZwhiV4BvqZ56BJby08YV/1cTaYae9rGuq0pS
         EEs3qJTuAmwkEk0Mgq/R57umFdZTJPz+LgdH4I8jRoUyjCvKvYjqcQkdXd2IJkxcHhQo
         RYq5b5pUYwdoogUNI34zMT1DrntyeIDCL9P9Eg3mR/mhba82cb0v2Gg1pGXFpQ9WcRJ4
         /mG5b7NechBGkvcOnFZ2Zu5qh/datghRd1ybVK+GPwMxAgJoEheS8fqZRiaSkQ0UGCuh
         yKva22vgQbWFPpqan4tb8KZ6yJhP2W1bomiyAPiKQZk5gQGSe7o6NihLj46qhZCW4CLN
         4vfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497431; x=1798102231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqPIJdNfAuD4ncCwBcLHhJX5WbOz4g4Z41+8+rGjSKk=;
        b=fGA5bSHWYlnKjZzVxOajjveVbwNxpV7jE5E0fCeTSe02f44kpGdSiGRGYLiYeEg1bf
         qKjSETx3Cx3RR3iYDctxHsGJ95nknBi6rj6ofOqyO7/ezPUKDVCvFPlNSGFCraAA+Fmv
         bbHAqTbHxnZKQWno6Q5zLUXOF385ahGiF9n3LV+/LAWhNA3PGjG6S1MBddhNkmPeq7oT
         aL95yl0VAJGLQHFgrwN6fMF1b18ZAECCkR9oIk437SnxpS2wegXwJXthWzhMMZyEl0Jn
         LM+omzDx+dMb1fDJTT/9hC1Cj2gBqUWP+nx2RSxaAmPr9SkOmZb0/SY4FhIsr/1rnKUg
         pzpA==
X-Forwarded-Encrypted: i=1; AL+hErGnBOexXUTebOJNLVTYO3FgGLZzMeAWclAiBTc1vE7uA2TeNr5+wEtA561Rtmk7/6+UjbQU02b3TT93NA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNl6Zq8OvNdqdji1EfAOvGq04fPYpQGGJqFC48/c2Lt9sxVTdH
	aaC8nrQjBMcRXewIutu5Uj+po4vEzQliNIxpiAp07OnEf+iQncVBOSVX
X-Gm-Gg: AZFdTZfcMMi1n39de6LttSqF+X3t5A6UWALlaJUzZJViyegm3TkQCg+j8/b7R56rLNO
	lBbIr8fL80DeScaw8DOuLYQ0BhiVtF5tbSae3NBPhax1z2sihkzaw7omiYMIyOsQZqiolLupdGM
	I0bO954HoUtbCWZVdRUp6W5EakW/Lwnh/yGrcxrPGbkJR/GqEp0pSOpYxtI1y3qu3hzr3Vyl8uU
	fHe7/XUoFX+rNmqJUamVnQcbBKjcgrWFByOzqy2f5IKwRmGTuCeFNenfE6Um7ozlFELnNM+YKa+
	ntZ/DlQPNTumkCM/dXEPdeLh5iMPMY7We6Ex0rWw+y6U4UkawYeahEm4JhMxH99lRRhudYt0W9V
	RyJYa61eAUTNd/uSAbGfXNUo7ttI6m427zHXyh8O72eKaiJ1RgLKQxtR4f9grZWTtgc4xAxlQsd
	snK0hDKnQpfNJJt2wNtjRtxaa7F6u8zU+EkzBB9/rfeRsN3W7IixUeb5jIUF4uk+V9NukB1u6zp
	80MGyE6hfYp0qgc8SkJ3g+2Fy4YVd9zNZc+8jAyqzVsUWBFP2z6ihUAIKTE+DX/kOpSeJEWk87f
	xzV0qpXRqhSA5v/NcLQConNu5Ljv12KzeOHADeKbrTpr9Q1sMxkYGll1KasmoE37y/3FTcMHjjV
	v2jlZrlj8bHRE9LJRceVnSKy7OTOWEyCXPQ4GgFNk5cRmqC1+
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr1056563c88.12.1797497431340;
        Thu, 17 Dec 2026 00:50:31 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm16785457c88.14.2026.12.17.00.50.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:50:30 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: tree-checker: reject non-dir inode sizes above S64_MAX
Date: Thu, 17 Dec 2026 16:50:20 +0800
Message-Id: <20261217085020.68640-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

check_inode_item() currently skips all validation of the on-disk
btrfs_inode_item::size field.  Because VFS represents inode->i_size
as a signed 64-bit loff_t, any non-directory inode item whose unsigned
64-bit on-disk size exceeds S64_MAX becomes negative when loaded by
btrfs_read_locked_inode().

For a regular file, this directly breaks the buffered write path:
during a buffered write, btrfs_dirty_folio() compares the unsigned
u64 end position with the signed loff_t i_size, converting the negative
i_size to a large unsigned value so i_size is not updated.  A subsequent
call to pagecache_isize_extended() then triggers its signed
WARN_ON(to > inode->i_size):

  WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x248/0x3b0
  Call Trace:
   btrfs_buffered_write+0xf82/0x15f0
   btrfs_do_write_iter+0x6c2/0x8d0
   btrfs_file_write_iter+0x28/0x30
   vfs_write+0x610/0xee0

More generally, no non-directory inode should carry an on-disk size
that cannot be represented in a nonnegative loff_t.  Reject such inode
items in check_inode_item() with -EUCLEAN while continuing to exempt
directories so legacy filesystems with historical directory i_size
accounting errors remain mountable.

Tested on v7.4-rc7+ by flipping bit 63 of a regular file's inode size
in a freshly created mkfs.btrfs image and recalculating the leaf
CRC32C checksum so metadata csum validation passes: unpatched kernels
reproduce the pagecache_isize_extended() WARNING (3/3), while the
patched kernel rejects the corrupt leaf at read time:

  BTRFS critical (device vda): corrupt leaf: root=5 block=5242880
    slot=4 ino=257, invalid inode size: has 9223372036854775820
    expect [0, 9223372036854775807]

A matching legacy directory underflow image (0xfffffffffffffff0)
continues to mount cleanly, and all CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y
selftests pass.

Fixes: 496245cac57e ("btrfs: tree-checker: Verify inode item")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/btrfs/tree-checker.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index a2aa4013e..70b3fe31d 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1287,11 +1287,6 @@ static int check_inode_item(struct extent_buffer *leaf,
 		return -EUCLEAN;
 	}
 
-	/*
-	 * For size and nbytes it's better not to be too strict, as for dir
-	 * item its size/nbytes can easily get wrong, but doesn't affect
-	 * anything in the fs. So here we skip the check.
-	 */
 	mode = btrfs_inode_mode(leaf, iitem);
 	if (unlikely(mode & ~valid_mask)) {
 		inode_item_err(leaf, slot,
@@ -1319,6 +1314,17 @@ static int check_inode_item(struct extent_buffer *leaf,
 			btrfs_inode_nlink(leaf, iitem));
 		return -EUCLEAN;
 	}
+	/*
+	 * The on-disk size must fit in a signed loff_t.  Skip directories
+	 * as their size accounting may be incorrect on older filesystems.
+	 * Leave nbytes unchecked for the same compatibility reasons.
+	 */
+	if (unlikely(!S_ISDIR(mode) && btrfs_inode_size(leaf, iitem) > S64_MAX)) {
+		inode_item_err(leaf, slot,
+			       "invalid inode size: has %llu expect [0, %lld]",
+			       btrfs_inode_size(leaf, iitem), S64_MAX);
+		return -EUCLEAN;
+	}
 	btrfs_inode_split_flags(btrfs_inode_flags(leaf, iitem), &flags, &ro_flags);
 	if (unlikely(flags & ~BTRFS_INODE_FLAG_MASK)) {
 		inode_item_err(leaf, slot,
-- 
2.53.0

