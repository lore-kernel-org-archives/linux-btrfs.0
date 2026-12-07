Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660352;
	b=F7iYfd6u0rEerlGk0DmBbVjIjvfFkLkJkxovItuN0JeQGavGR7n6ZYAEs4rkA8w3wrn0
	 3n83QBAPe8ldVNZnyppv5ZfOI0ZlBrvzsED2qnHqHvHNFUk78Iyo1qk97Zm+4OBBhacnX
	 TJ0usE2fLWuYnd0JRvsBNtpyhy1MIjBK1qpXpzJUVaQ8si6PbZGsDj3sjsafuupCiAFZa
	 wKcFmrGiZeB10Rg+jfpUML1V9YhhcDEe8tIh7EN+bPVNHjHWjXgyVni9CgKzuHWVcHRE8
	 O7iFJ5ojktYfCAm7frEkekxmHT76rA0gKLG92IxHzZA1S+JXE7oipTjoCeyh1r1LkpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660352;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RZ5+3AZoAYzfZbx7SQJOx38C76vGd/xR8vgGrv1WyLg=;
	b=I+BRY94PDmoPpkXeor1cubfyfXb9JVZgVLhPnbo2Rg89X1OadpxevoSGrb6gXeWHWmpk
	 nDnRXefVK0OWFzN347VuNQbKpgK0bGbXyTz7lZyq6MY17QESwZAWeEu42tL4r821zzeuC
	 BOLCc3GzswFgpejFAm1+ojbYKxpg4YNj+/Eu47jd66zyGKI7qRxk1MDWLOxrTmIKvAshH
	 2mIXgOvunC+c78LA/2vyfVV1Ri1XrtI8avoiroG03k7PD2qUtZtluDzaMZ6OQZv62lrO7
	 qkA2cB6WV8VXpElxGp5+1a+CAaet7taczs7HI84c3JBd7YhrgfMamNLWpJaxMqbEQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHlC0uiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF756606A334
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHlC0uiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48CF71F00936
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 16:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660351;
	bh=RZ5+3AZoAYzfZbx7SQJOx38C76vGd/xR8vgGrv1WyLg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=PHlC0uiEMb04eEQWJ5Rw8CwwKXm1bCz5Dne1vt7AdNKHsPC8rGY9ngf3rUizU2IUw
	 QARqIbiApW3si4bRorjn6Fs4811hgyhQIJBLODFh7kzeDJ1sRfNNelzuhVvrclbWVl
	 zfDFxCtZCGKxX2bc7s98wMOJog3uUrktJDQ8PJD3bOgyF3wRJOdKsfotWW28zTFDjq
	 IX8dOhWZ85crDSXtsN8+mC+IhiAfA7EKuhWHEMSHHD4UwRMCIr5GOeKpnAadYSf+GV
	 YyAvsjzYmTi47VJT4fb0SS9cwwErhM7a2iT+azYX0GzJmiqTJRjU01tvezR8xz4eBs
	 pJLVGcFCYUvdg==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH v3 3/6] btrfs: factor out code to log csums from ordered extent into a helper
Date: Mon,  7 Dec 2026 16:19:01 +0000
Message-ID: <710675bac9edfab38d6a9204b581f02f9eea5509.1796660254.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796660253.git.fdmanana@suse.com>
References: <cover.1796660253.git.fdmanana@suse.com>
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

In preparation for upcoming changes, move the code to log the csums of
an ordered extent into a helper function and use it. This will help
reduce the size and complexity of log_extent_csums().

Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/tree-log.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index 593e24b310b9..44c1149f2a3c 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -5045,6 +5045,23 @@ static int extent_cmp(void *priv, const struct list_head *a,
 	return 0;
 }
 
+static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
+					 struct btrfs_inode *inode,
+					 struct btrfs_ordered_extent *ordered)
+{
+	struct btrfs_ordered_sum *sums;
+
+	list_for_each_entry(sums, &ordered->csum_list, list) {
+		int ret;
+
+		ret = log_csums(trans, inode, sums);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int log_extent_csums(struct btrfs_trans_handle *trans,
 			    struct btrfs_inode *inode,
 			    const struct extent_map *em,
@@ -5066,7 +5083,6 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
 		const u64 ordered_end = ordered->file_offset + ordered->num_bytes;
 		const u64 mod_end = mod_start + mod_len;
-		struct btrfs_ordered_sum *sums;
 
 		if (mod_len == 0)
 			break;
@@ -5110,11 +5126,9 @@ static int log_extent_csums(struct btrfs_trans_handle *trans,
 		if (test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags))
 			continue;
 
-		list_for_each_entry(sums, &ordered->csum_list, list) {
-			ret = log_csums(trans, inode, sums);
-			if (ret)
-				return ret;
-		}
+		ret = log_csums_from_ordered_extent(trans, inode, ordered);
+		if (ret)
+			return ret;
 	}
 
 	/* We're done, found all csums in the ordered extents. */
-- 
2.53.0

