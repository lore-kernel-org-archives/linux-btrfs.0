Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651767;
	b=LgUDKx79Y0ao90LJnGfgjLtrRO5o1E+aSRpLFig02hI/GiQhiW6crFXXxXMGSieKArm9
	 dTlUuaiYLfJPbLN/2U4Yj1f4HqRWbFhe1II1o9c0zjp4CbAfja3cLW7YYwQ6ve4mPCqdF
	 ciqbC/y85eePk++fnNI16myg54DlSFn82ZpptdF3VjX40TzkKCi4M9IfhlbibLZ1/1QRp
	 IB0gxoy2RBGX3syIC1NV3NPQXO2cBFdNtNVsl6NzLzlrGD1g8ns/XQ28m+8UyX4T3/ogW
	 kn64S+sw1Wm6WSlVbL4VYlMF8CfwZriPvSZZeRdDFtFA0OS7B1NzibS+9e0P0aAg84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651767;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f4Rb60UUFWztvJRO+aVnxxVyFV1KyJ9aS5CU0Eb8bTE=;
	b=DmRZFfaI8/Hu8k1CvQjDj8IJVvZMDdyoxAibbgGEsuQXAyDIrU3/223hGWRM8h/tDTQF
	 5woOtg8NAF3Qqde+PSyrqpZ9EZ1z0KFuNpZviGtORV/t+IuZeFovtrf/YIcSDN5R8LMhL
	 vSp1hoGbFvuxW+uNXZ2tvL/dj6El5oLgW4K0oprZw+FEusOLB6g58Y+aeCCDPRNCR98BD
	 0GN6nF5qebipL+u7iVStLK9S5OUGxUGVofofli28QQsXgqq3WVKt13qWAB0EHHXocINhP
	 ADLeFDw5tz/d0HIsRXgwwegOQI+pSwduHT3gxdsU5oPbD6AA8FPZVLh6HAHSFV5WIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odWas6z+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC94606A32D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odWas6z+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D915D1F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651767;
	bh=f4Rb60UUFWztvJRO+aVnxxVyFV1KyJ9aS5CU0Eb8bTE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=odWas6z+w5cWTsdV7IhJQ1+tPLZ1/p9Ll6yxmOkL2TORqOXL2aZtt7C0bs6/uQm0r
	 EhxAkf18URp6ZxcPVBQMJrAJ5Tx53H1cGI+MLgugyOWPkvd2fmLujw9yw2Hei0jduS
	 iWY7TScKIs5S4wzlGtSTnL7NQswCpm9BYhhVTjjE9ZD7G0pUC9W7+OddhSx5hiTDyz
	 snRvTTyXn4NgpqpgFpEi1Xdf3lguhT/aoHjcBiR6rWEcPckiQD4BD7alKtLk4L4zaT
	 617mFom7u6H8J8DomirHKIpAcoWSkF9swQQM5ehfbs4KTGVJ3ZBHf1Ej8/i6dbYBqs
	 wqkayAY5dDepQ==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 5/6] btrfs: warn when we don't find all the csums we need to log in the csum root
Date: Mon,  7 Dec 2026 13:55:56 +0000
Message-ID: <4e11150ebfead2d7918a54013f8cd4b4b8430d21.1796650570.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796650570.git.fdmanana@suse.com>
References: <cover.1796650570.git.fdmanana@suse.com>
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

From: Filipe Manana <fdmanana@suse.com>

If we can't find all the csums for an extent from its csum root, warn
about it and fallback to a transaction commit.

We've had some bugs in the past where for one reason or another we were
not logging all the csums, and this was happening silently.

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 43cd0e907d49..e08062a9e59b 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4783,6 +4783,7 @@ static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
 {
 	struct btrfs_root *csum_root;
 	LIST_HEAD(ordered_sums);
+	u64 logged_len = 0;
 	int ret;
 
 	csum_root = btrfs_csum_root(trans->fs_info, start);
@@ -4803,12 +4804,22 @@ static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
 		struct btrfs_ordered_sum *sums;
 
 		sums = list_first_entry(&ordered_sums, struct btrfs_ordered_sum, list);
-		if (!ret)
+		if (!ret) {
+			logged_len += sums->len;
 			ret = log_csums(trans, inode, sums);
+		}
 		list_del(&sums->list);
 		kfree(sums);
 	}
 
+	if (!ret && WARN_ON(logged_len < len)) {
+		btrfs_warn(trans->fs_info,
+"did not find all csums for inode %llu (root %llu), wanted %llu bytes found %llu bytes, falling back to transaction commit",
+			   btrfs_ino(inode), btrfs_root_id(inode->root),
+			   len, logged_len);
+		return BTRFS_LOG_FORCE_COMMIT;
+	}
+
 	return ret;
 }
 
-- 
2.53.0

