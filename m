Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455123;
	b=aMBydByrixwlCtXD++hQGm0bwjeAxk262nDjU/ApWbK3s9fuSsem23t/4kCyOENGLZJQ
	 uE+GbISbfOTETnEoNEgOQA/H0lQlc8y+ybF3iuhejdiCd6uGpaYzKGgAofik9+josiE9k
	 RqAoRdaTRtOCVb99KaGg6SLFYRpN1/P+KVYD56eFcBzb7cVTvhvlRbXcLBbNxWHylnWYh
	 exaw0VTA23CZ5aEqitQO/UZhGkAnROy7OzVN8kdzik/yhtEZyGlQD9Xusw98Ya0qgBt9A
	 OCEYl0VkCCX8mD89HWYQShanhosglGQ79W3yxOmk1tVpz2JUz3+1kQec4WGNfoS9p9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455123;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zDnVGNezK/+t1diy7CaZAspm6LnOIGFuIDungjGekkk=;
	b=UiKzDCwt8hMKH0Q8Wwt+AfcPpM9dM5NdVh4RH4JGYCVfXw1UQLu5SP2+x9v/55Gaz9WI
	 mc7QR47pEHda+sLJB/TqKW2I4WLTd0Limd3Bb/soSY3oDh+jA4l+xFX7vcnJz7e1HrWgr
	 rV+vfeqonw5w3Wyx8FZDqm4q2PbpNZXzPFqI5Y/wRoiin5V9OKncdiReMAjNvKPw34IXh
	 FxeClvf4BNAI9htTj2NOm3Jh2obcHa17k7KF70gnaJ+f4MA4CPueQFmpn74RtX//P3Nqp
	 glilGL4sHj4WtZEv/VxCj4mr4eXuG0fw/9oH18h0W7YNhlwrNYcXA+vIKnpH6qNt/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NvdRyFZT;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902D5606A32F;
	Sat,  5 Dec 2026 07:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 902D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NvdRyFZT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zD
	nVGNezK/+t1diy7CaZAspm6LnOIGFuIDungjGekkk=; b=NvdRyFZT6pZo5c22CP
	yRoCXSzofWgyBXgHQ87cTgKXsa35AnL+sYSbPq3iALswM5wYVc4++G3GQkq94hys
	kMXSGdGgjnU0FFlhYNP9TP288TKEknqkqIIYSQYhr6LNPQKyjFySQuklZnx9ckvN
	l+qUexZjUbEHPbcyMZ6TozQsM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3Py63uhNrfjBCMg--.51903S2;
	Sat, 05 Dec 2026 15:18:16 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	Christoph Hellwig <hch@lst.de>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: zoned: split partially truncated ordered extents at endio
Date: Sat,  5 Dec 2026 15:17:30 +0800
Message-ID: <20261205071730.77541-3-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205071730.77541-1-zihengw03@163.com>
References: <e7b96c5c-aeef-4168-9dfa-a912326706cf@wdc.com>
 <20261205071730.77541-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3Py63uhNrfjBCMg--.51903S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GF1UXw13Cry5ZryxAF1rtFb_yoWxJryxpF
	W7K3WfJr48Jws2kFs7ua10yw1Fgrs7J3WrJr98t39xAay3Jr1avryIvw1FyFyayr4kZr10
	qr1UtrWUKF1DAFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jtL05UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rh8zGsTurjlfQAA3n

In btrfs_finish_ordered_zoned(), the early return for
BTRFS_ORDERED_TRUNCATED only handles fully truncated ordered extents
(ordered->truncated_len == 0).  When an ordered extent is partially
truncated (0 < ordered->truncated_len < ordered->disk_num_bytes),
sectors at or beyond i_size are marked finished without submitting bios
or adding btrfs_ordered_sum entries to ordered->csum_list.

The loop then compares the accumulated csum length against
ordered->disk_num_bytes and advances sum with list_next_entry(sum, list)
without checking whether sum is already the last entry on
ordered->csum_list.  This walks onto the list head inside struct
btrfs_ordered_extent, reading garbage logical addresses and triggering
WARN_ON_ONCE(!block_group) in btrfs_zone_finish_endio() as well as
"Unable to find block group" errors.

Simply stopping the loop at list_is_last() and falling through to
btrfs_rewrite_logical_zoned() is also insufficient because it leaves
ordered->disk_num_bytes larger than the zone-append bytes actually
written, breaking zoned accounting and causing hangs in testing.

Stop advancing past the last entry on ordered->csum_list, and when
len < ordered->disk_num_bytes split off the written len bytes via
btrfs_zoned_split_ordered() so only [logical, logical + len) is
registered while the unwritten tail (truncated_len == 0) is dropped and
freed in btrfs_finish_one_ordered().  Compressed ordered extents are
submitted whole so their csum_list always covers disk_num_bytes and
never enters this split path.

Also move nodatasum dummy-csum freeing into a helper called from
btrfs_zoned_split_ordered() before btrfs_finish_one_ordered(new), which
avoids passing dummy csums into add_pending_csums() on both the new
partial-truncation split and existing non-contiguous splits.

Found by LLM-assisted static analysis; reproduced and verified in
QEMU (KASAN + LOCKDEP + BTRFS_DEBUG + BTRFS_ASSERT) on a zoned null_blk
device across default, commit=1, nodatasum, and qgroups mounts followed
by btrfs check --check-data-csum.

Fixes: 71df088c1cc0 ("btrfs: defer splitting of ordered extents until I/O completion")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
- Split off the written len bytes via btrfs_zoned_split_ordered() when
  exiting the loop with len < ordered->disk_num_bytes, instead of
  falling through with the oversized pre-truncation disk_num_bytes
  (flagged in v1 review and confirmed to hang in QEMU testing).
- Move nodatasum dummy-csum cleanup into btrfs_zoned_split_ordered() so
  split-off ordered extents free dummy csums before finishing.
- Added patch 1/2 to fix BTRFS_ORDERED_TRUNCATED handling in
  btrfs_split_ordered_extent() (found when testing the reproducer).
- v1: https://lore.kernel.org/r/20261204031023.1758536-1-zihengw03@163.com

 fs/btrfs/zoned.c | 50 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index bdadc704c..3bc090cf3 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2111,6 +2111,28 @@ static void btrfs_rewrite_logical_zoned(struct btrfs_ordered_extent *ordered,
 	write_unlock(&em_tree->lock);
 }
 
+static void btrfs_zoned_free_dummy_csums(struct btrfs_ordered_extent *ordered)
+{
+	struct btrfs_inode *inode = ordered->inode;
+	struct btrfs_fs_info *fs_info = inode->root->fs_info;
+	struct btrfs_ordered_sum *sum;
+
+	/*
+	 * If we end up here for nodatasum I/O, the btrfs_ordered_sum structures
+	 * were allocated by btrfs_alloc_dummy_sum only to record the logical
+	 * addresses and don't contain actual checksums.  We thus must free them
+	 * here so that we don't attempt to log the csums later.
+	 */
+	if ((inode->flags & BTRFS_INODE_NODATASUM) ||
+	    test_bit(BTRFS_FS_STATE_NO_DATA_CSUMS, &fs_info->fs_state)) {
+		while ((sum = list_first_entry_or_null(&ordered->csum_list,
+						       typeof(*sum), list))) {
+			list_del(&sum->list);
+			kfree(sum);
+		}
+	}
+}
+
 static bool btrfs_zoned_split_ordered(struct btrfs_ordered_extent *ordered,
 				      u64 logical, u64 len)
 {
@@ -2125,6 +2147,7 @@ static bool btrfs_zoned_split_ordered(struct btrfs_ordered_extent *ordered,
 	if (IS_ERR(new))
 		return false;
 	new->disk_bytenr = logical;
+	btrfs_zoned_free_dummy_csums(new);
 	btrfs_finish_one_ordered(new);
 	return true;
 }
@@ -2158,7 +2181,8 @@ void btrfs_finish_ordered_zoned(struct btrfs_ordered_extent *ordered)
 	logical = sum->logical;
 	len = sum->len;
 
-	while (len < ordered->disk_num_bytes) {
+	while (len < ordered->disk_num_bytes &&
+	       !list_is_last(&sum->list, &ordered->csum_list)) {
 		sum = list_next_entry(sum, list);
 		if (sum->logical == logical + len) {
 			len += sum->len;
@@ -2173,24 +2197,20 @@ void btrfs_finish_ordered_zoned(struct btrfs_ordered_extent *ordered)
 		len = sum->len;
 	}
 
+	if (len < ordered->disk_num_bytes) {
+		if (!btrfs_zoned_split_ordered(ordered, logical, len)) {
+			btrfs_mark_ordered_extent_error(ordered);
+			btrfs_err(fs_info,
+				  "failed to split partially truncated ordered extent");
+		}
+		goto out;
+	}
+
 	if (ordered->disk_bytenr != logical)
 		btrfs_rewrite_logical_zoned(ordered, logical);
 
 out:
-	/*
-	 * If we end up here for nodatasum I/O, the btrfs_ordered_sum structures
-	 * were allocated by btrfs_alloc_dummy_sum only to record the logical
-	 * addresses and don't contain actual checksums.  We thus must free them
-	 * here so that we don't attempt to log the csums later.
-	 */
-	if ((inode->flags & BTRFS_INODE_NODATASUM) ||
-	    test_bit(BTRFS_FS_STATE_NO_DATA_CSUMS, &fs_info->fs_state)) {
-		while ((sum = list_first_entry_or_null(&ordered->csum_list,
-						       typeof(*sum), list))) {
-			list_del(&sum->list);
-			kfree(sum);
-		}
-	}
+	btrfs_zoned_free_dummy_csums(ordered);
 }
 
 static bool check_bg_is_active(struct btrfs_eb_write_context *ctx,
-- 
2.43.0

