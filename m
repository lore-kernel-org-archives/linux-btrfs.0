Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699020;
	b=TX90mbRUpdDkzEd3ZUptTOde63N9Pu9A3fVPLMlyDAW7QfcD+SasEZYzPtSnD5y9xrtm
	 Q6JuRGbsfHpXF+akC/8n4rtIeT/TBSb1EkjupMGYbzjrTL03CO5EmmGJhxJlDHve1xAJa
	 N8eWEU1vSHkrmT+fB25+LbMPMkPaCm1t7WxPl775zC+myf0clM9vTQD3aeeeSG6ukpBzQ
	 UxrpTN5RpkCozmB3Rdxtdl6UnBhuRLkXN62X0WXBA8hFpfpZn8D8OZaGlI1oArJ59ZBUa
	 iBNQFwAqM02vaQfwGnenmroQzejUfu+gR1t7dkTHEOZJUavIf1kDsYv651eVS9aEf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699020;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xy3vcrs0hRJm0XWtYIoIa13kbuQjAr/6cbPb9Ggz+2s=;
	b=bm9l/0TnG3R8RWdBsyxlMf6cRGhISR/OkZC9zfb3jfWpt8YQzR1BeKXkWPQf0mBvOz8U
	 gtOOVBXN2XkAlAgOJhsbG/Uqp0RbTZO5OXZnubfZoOoMiTGxRgZwXllpvzHsFXsoknhuB
	 peO0G8ccTup/1mCa49iDhbItU7M9weC9myt/hPQz5lL3Sf7v52p+4searTDsd47xC0jQA
	 7bxScS0K2duVKwrrD1YgKwh1Z8RQxPBfWER6shXjLGzOziRqipxaanTf9WhAZHGTQ3b1U
	 1ejWghnnd7vumtdudbNF4RAiiDNmIw151DLuA0hRd/PGXbdXFNqjVC7ICMDxre9WlXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fq4pHToY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCA9606A332
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 16:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fq4pHToY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0447D1F000D9
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 16:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699020;
	bh=xy3vcrs0hRJm0XWtYIoIa13kbuQjAr/6cbPb9Ggz+2s=;
	h=From:To:Subject:Date;
	b=Fq4pHToYwDosHk3b1DP0S//9NqaGOgYLhCvlkKMDyYnwItGs6a8AhD3awbKlROiZH
	 cbvg8f29ZaaXGl1zDQJy1NdOTd7Xo9BDNiw/+0s2NXjhhuBDENWrDtqfM6NET1ssCm
	 3P7mLOBl1ILKGc59J7jN3jqHx4YwPcSP0AXUw4DNHU/N2jXYLDe0wimiRO2CTw/aw2
	 lYMtkae7/xbQjnSkG5Qp9ttEQI4yaGljRwehcwMNwf7HgulkdnBy23LIPLG7XXBrfO
	 0WXoTPUl5BGMW7F253NEZaiy5N5Qy/zatC7LU3k8szNaQe8AzNU/sBSmHihxYmL5DW
	 0t+92+VkOa1xA==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: fix use-after-free in btrfs_remove_free_space()
Date: Sat, 19 Dec 2026 16:50:17 +0000
Message-ID: <7785a08ef649ed5266dfa45d85895b976ab2178f.1797698884.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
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

When removing a range from the middle of a non-bitmap (extent) free space
entry, btrfs_remove_free_space() shrinks the existing entry to the prefix,
re-links it into the free space cache with link_free_space(), and then
drops ctl->tree_lock before calling __btrfs_add_free_space() to add the
range for the suffix. However we pass info->trim_state as the last
argument to __btrfs_add_free_space(), and since we have released the lock
ctl->tree_lock, 'info' may have been freed by a concurrent task doing an
allocation, resulting in a use-after-tree.

Fix this by saving info->trim_state in a local variable before releasing
the ctl->tree_lock lock and then pass that as the argument to
__btrfs_add_free_space().

Fixes: a7ccb2558524 ("btrfs: keep track of which extents have been discarded")
Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/20261219061416.3847724-1-cucdylandeng@gmail.com/
Signed-off-by: Filipe Manana <fdmanana@suse.com>
---
 fs/btrfs/free-space-cache.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/free-space-cache.c b/fs/btrfs/free-space-cache.c
index 4f2954234fc4..a569566f117a 100644
--- a/fs/btrfs/free-space-cache.c
+++ b/fs/btrfs/free-space-cache.c
@@ -1635,6 +1635,7 @@ int btrfs_remove_free_space(struct btrfs_block_group *block_group,
 			goto again;
 		} else {
 			u64 old_end = info->bytes + info->offset;
+			enum btrfs_trim_state trim_state = info->trim_state;
 
 			info->bytes = offset - info->offset;
 			ret = link_free_space(ctl, info);
@@ -1656,7 +1657,7 @@ int btrfs_remove_free_space(struct btrfs_block_group *block_group,
 			ret = __btrfs_add_free_space(block_group,
 						     offset + bytes,
 						     old_end - (offset + bytes),
-						     info->trim_state);
+						     trim_state);
 			WARN_ON(ret);
 			return ret;
 		}
-- 
2.53.0

