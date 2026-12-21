Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865238;
	b=YRHKopQXEj3c4K/SyH4le8Dnf6eQJWavW7QV6+MqlyRofbzjr3gHQfSZXSvCL20XdeaI
	 lHiB28luFElFddzh7xGI0iMlUax1h6AGLw5WB3FHm63EAvSlvwatrAebL2Uw1abJeewZ0
	 b+ag+e6ZwttWyKD3TYrtRCUzgVNnRmac6G4cXsV41umTOucDUdSRzgOSIr/918lCl0UMl
	 /zHYclCGBjBr9du40m83apLPySqF+wWdFplOySzP5w34dcIx1/WKBJRp7KpDp6iBa3toH
	 iKiCgwsdAUDwcOosZjzxaP1MGFdi6nTputV5VGC/bRYl5vPTPR2QU478DvygOHPi+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xba195BA+poynI+in7LD1G5taBkrjuPQjEM2EVhhmb8=;
	b=P7eE5d+40yxF5Tqh5O3QHejue2ilc71wta+DicXe6PK3eWzRmgbkHUKUg4i7ql/hxDRs
	 YN80qSmpaPRAPz/woAHIZtzLhlxlvcQVAk9zpdLwPZpUlOf/KgTCT5IFx9EI/QfWinEhd
	 KF21G21+XXZLKchYI1Tt+czw7smzkNe9oymFSSr/j8K+hT56uNNuxtDAP6AiPzAK+ZaLa
	 ikJiMok5vP0AgaQX0BLbQv2QnNh1Oazgo0srnUnduCWDwpxTNt4u3rHRCcmlyE5d+CZNp
	 U0gqoYcv2xQ9niuLqxs72t7Lag3Q6xb9WXsStI159FiH9dZTbUL5iY/eFm/wkKHJ1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8pRiH7n;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BFD606A333
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63BFD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8pRiH7n
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b978so125601c88.0
        for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 07:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865236; x=1798470036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xba195BA+poynI+in7LD1G5taBkrjuPQjEM2EVhhmb8=;
        b=N8pRiH7no1onbdHq7CLWDK7hHD9tzv9w6B4q1H8loCKSw0wGGHXw2Aa9dWRHYKYgac
         f0iuv8xZ+JZ0GE64C4RcnkA2KPh/lA8OzXq4BX0O9XrlPXQgj3teZpDfx1z7bYiGyotN
         IIeXyowXTmlMdnBl5w3kMzdFpvZfkGPKd0rWGaACRnWApt0NMqrlC/rGqUK75ztLpi+A
         JEyeF4HAR3kwMcY3dcK+JYA8c9T2cli0lThP1pALH5bYV3Ejz0Na5jCjj6ptrT46J3l5
         Rv0xEA1zW7yCm/PEr8/Yq16FsFoGP6lKOW+TucSGK4yBPnFutKtZklpJmYVjf/+0axXP
         kRFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865236; x=1798470036;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xba195BA+poynI+in7LD1G5taBkrjuPQjEM2EVhhmb8=;
        b=uayroHito5FoUH1opMh+tovJF8vi0IluucOC5aEjuI4gfxmu02bI/VLVyqD43hGc0U
         VK/coAu3U+TSWvGEZO4ZF3jk+ZB5oYZd3UwzJ/IMMcU+sdSVm3xfKEzv3EYWzNXugtZX
         1ESunXZuPfUQQOPA8GQJwN894dS/B0QKTmA5DJqWKQVGNZSutPWiIF8UnwzwMFqCZGLm
         Z4NS8IJrNNH6QzALCXxBYzLAtudGA2jGejR7fR8i2YX2q/Xm8jDjjXbNU3Lymu44sVdw
         pz2PsB1c9u40VZl4nAEhmN+8zOstwQJHgEFFf5Ifmbf1+9dHzaUtTns178jRRrTIDJYH
         oUGA==
X-Forwarded-Encrypted: i=1; AL+hErGHOHWzVXRa3ZCpqWIhhXyLNOxMrj02GTQsyPgbvT2YB8nzoqPT8duMxD1KVssZxUlmWuG0UOJ16AYNTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFttl0FjHUIIAA5+wtdo/Xw6bfOfXYaN/oBazKoYOYz+aTeZb6
	KxNNzQaVXTML45UnTtnKeWDT12HYLPYrknB3V5Xd+ir53a2jDTvDAiZn
X-Gm-Gg: AZFdTZcdoFDg29M3t+Md95TdYx9EkM7fPa+PkkO6kJcADnw7SWXKGJf2QdgSsrzX95k
	GHMMR8xy13IvNbkThuPOzwfZCzvjwBJQOM3pb5/tSDfFfdU41VeXGEGW0jmDYPPjiraaa98ICH9
	o5k+lWMs0A7mSzA/KjG2OHAmexfT89hdgzQInaGmf/6zAlVOrHt+8OB52H8U/QKE5UoX3Fa9Jly
	xYEOXQtQXXxQwq+YC1UEqKBUVpnamH0ABl5hBqc3m7fKZxG6Ev4+f1gcsrS13qGy2a240k8In9x
	53/Hcew/kfsgg3HGZCy7XNeHzkVhXTmMitfKboGb6MJ2vBIDPesSGUa3BFiSF+gBgYT14Lvw5cA
	OPlUfOmiWgOABgSfw+F675LoATbCUzXr5+UzeKy2U/tlBCQ2aIry7mmdKFpj7ngjU1lMOxsDEGO
	IaUEs8N+2k3Rekqh3xU77XZ2Vp/CFZDRbYIDhS1Pqke4AkFBHyEg81V0d/Q6oNZ7Y3PKX13rV+z
	Vj/F+VLsHyNlQ3C4o1m3bbZWnTbyQGO731o42KUwDPwBKpkQewt+Y2JD7KeqPFVWzmNWbUumNED
	HsdQo7yrIpaTy7UxA+tzU3rVhftwZgFewK3CLto=
X-Received: by 2002:a05:7301:da0d:b0:38a:a659:4899 with SMTP id 5a478bee46e88-38ad4ac3f22mr262054eec.9.1797865235738;
        Mon, 21 Dec 2026 07:00:35 -0800 (PST)
Received: from arch ([40.81.193.34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad286cf01sm1094469eec.3.2026.12.21.07.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:35 -0800 (PST)
From: Shuran Liu <electronlsr@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Zesen Liu <ftyghome@gmail.com>,
	Yinfeng Lin <lin.yinfeng@outlook.com>,
	linux-btrfs@vger.kernel.org,
	Shuran Liu <electronlsr@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: qgroup: drop extent records for freed unwritten tree blocks
Date: Mon, 21 Dec 2026 23:00:26 +0800
Message-ID: <20261221150026.145835-1-electronlsr@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When full qgroup accounting is enabled, allocating a tree block for a
filesystem tree inserts a btrfs_qgroup_extent_record with num_bytes set
to nodesize into the transaction's dirty_extents xarray. If that block
is freed in the same transaction before being written and its delayed
refs cancel out, btrfs_free_tree_block() returns the range directly to
free space without removing the dirty_extents record.

On mixed block groups, a larger data extent allocated later in the same
transaction can reuse that bytenr. btrfs_qgroup_trace_extent_nolock()
then finds the existing record and keeps its stale num_bytes,
under-charging the subvolume on commit and underflowing the qgroup
counters (causing -EDQUOT) when the data extent is later deleted.

Fix this by removing the dirty_extents record in btrfs_free_tree_block()
before returning the unwritten block to free space.

Fixes: 0ed4792af0e8 ("btrfs: qgroup: Switch to new extent-oriented qgroup mechanism.")
Cc: stable@vger.kernel.org
Co-developed-by: Zesen Liu <ftyghome@gmail.com>
Signed-off-by: Zesen Liu <ftyghome@gmail.com>
Co-developed-by: Yinfeng Lin <lin.yinfeng@outlook.com>
Signed-off-by: Yinfeng Lin <lin.yinfeng@outlook.com>
Signed-off-by: Shuran Liu <electronlsr@gmail.com>
---
 fs/btrfs/extent-tree.c |  3 +++
 fs/btrfs/qgroup.c      | 18 ++++++++++++++++++
 fs/btrfs/qgroup.h      |  2 ++
 3 files changed, 23 insertions(+)

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 517078a89a29..e2beb927c353 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -3694,6 +3694,9 @@ int btrfs_free_tree_block(struct btrfs_trans_handle *trans,
 
 	WARN_ON(test_bit(EXTENT_BUFFER_DIRTY, &buf->bflags));
 
+	if (root_id != BTRFS_TREE_LOG_OBJECTID)
+		btrfs_qgroup_free_delayed_record(trans, buf->start);
+
 	btrfs_add_free_space(bg, buf->start, buf->len);
 	btrfs_free_reserved_bytes(bg, buf->len, false);
 	btrfs_put_block_group(bg);
diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index ab382f41957f..89d0702008f5 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -2214,6 +2214,24 @@ int btrfs_qgroup_trace_extent(struct btrfs_trans_handle *trans, u64 bytenr,
 	return btrfs_qgroup_trace_extent_post(trans, record, bytenr);
 }
 
+void btrfs_qgroup_free_delayed_record(struct btrfs_trans_handle *trans,
+				      u64 bytenr)
+{
+	struct xarray *dirty_extents =
+		&trans->transaction->delayed_refs.dirty_extents;
+	struct btrfs_qgroup_extent_record *record;
+
+	if (xa_empty(dirty_extents))
+		return;
+
+	record = xa_erase(dirty_extents,
+			  bytenr >> trans->fs_info->sectorsize_bits);
+	if (record) {
+		ulist_free(record->old_roots);
+		kfree(record);
+	}
+}
+
 /*
  * Inform qgroup to trace all leaf items of data
  *
diff --git a/fs/btrfs/qgroup.h b/fs/btrfs/qgroup.h
index a29b4e216f25..7da0fe81e7ee 100644
--- a/fs/btrfs/qgroup.h
+++ b/fs/btrfs/qgroup.h
@@ -371,6 +371,8 @@ int btrfs_qgroup_trace_extent_post(struct btrfs_trans_handle *trans,
 				   u64 bytenr);
 int btrfs_qgroup_trace_extent(struct btrfs_trans_handle *trans, u64 bytenr,
 			      u64 num_bytes);
+void btrfs_qgroup_free_delayed_record(struct btrfs_trans_handle *trans,
+				      u64 bytenr);
 int btrfs_qgroup_trace_leaf_items(struct btrfs_trans_handle *trans,
 				  struct extent_buffer *eb);
 int btrfs_qgroup_trace_subtree(struct btrfs_trans_handle *trans,
-- 
2.56.1

