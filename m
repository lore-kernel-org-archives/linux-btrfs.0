Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260628;
	b=xRSX2eMgRkIbfSaACfF1n6dT+DprTD64WgWe3bPbx2hB2A20q0ONuYV3ebEQVWVBjazo
	 bk/NDz8fJOqkaFgcK2WICLmNNq0WjzwR8hyg977/mZH42GqS+1U1w1oqiQBhAJQQdOBLZ
	 zHzIrSboCXkVFw3yFBy31J7QvmI8P8+Ydt3FZ0eyzqZM8JsnLssxVNEG0PBRhQCPhXyw+
	 Z1/3W+hN4afpvqaeP5n7oqQZoVl3raVWFnFQo1g/BY3zLb8iqVhzPrm2hCxSVpDwVl8nb
	 DnY7az+3j8yKETcrcnEChMgfUac27kT49SE7mOZVwsDSaXQRt1VksREQdimuKKYxIfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=+R/H+d2OcfqY0+KXx+tWIutS6ZelWm0f4x7y4EqBTWg=;
	b=qFapgs1ZsPo3JWNP3nY+JTaxrN0JLB0wzHGxV10Dw9gdu6i64T6fQkubkbrmdNyFY/Jt
	 WV5X+SyGN0ihVpAJpe1f8sp8XZFhraZ/Dsat8LHVF67826m6d4EaSWL/yopRNPWG3Da5Z
	 e12/tyAi+frTWV+zyFNnZUcWafcCJMF4xRPPtTYUdTZeyKfzoJvA9HQFK4JD4nuo5oWzi
	 SKnCBzwnA6Ul3Hc1wUCjEcnGunntaw411WkwSMNaChTuJ/fzg4rv0KNJlMzW/ZpXVXCFV
	 YB2MuJPINRpIR47XmDSzeYQEBylwHc8qVL8bc9Nf8VujYK8Pyew3olX3tqYIPLjXTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=EdLkDiFH;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96083606A338;
	Mon, 14 Dec 2026 15:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96083606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=EdLkDiFH
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jp3N22Bj5z4xPSr;
	Mon, 14 Dec 2026 23:03:30 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797260610;
	bh=h9IrgDsMBR7VuQFO3RygVThzVnMe/HgHlogiD5u3zfY=;
	h=Date:From:To:Cc:Subject;
	b=EdLkDiFH/UnbumC5ifmxWS6jlnF0yG0zKwbDiUIbAlP4tArJtMv5NKSFnhJkJerGn
	 +3++HUjeh4tFH9f7Qy3z8uB8gnzpUJW8QYEUWSgCqZV9qnvoIAE2RX5tDjNi8PCIvy
	 RF8zxvic1cU6yFUI88OtX27GLXh/eOwTqTg4qSpf0ejx5LarPXykRnhXwtgVRipm/e
	 jDIfHWoZf/1jJ5RbZpg5YMZLyIBp8kwyT2bwfgxVO8H26VddKeEGBfKzvw8sGUAMQ3
	 x6SsdRQTxBhQR6lbAYnBPOfVvpoUMXXHo9e7h6q7Q3ygyQ8fDFJTbT0UgBjDof1cNr
	 ATxrcgDqbp7jQ==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6BEF3Q6v055732;
	Mon, 14 Dec 2026 23:03:26 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 14 Dec 2026 23:03:29 +0800 (CST)
X-Zmail-TransId: 2afb6b200541369-3f564
X-Mailer: Zmail v1.0
Message-ID: <20261214230329628HUupGzsSfAwC_aE51sWcR@zte.com.cn>
Date: Mon, 14 Dec 2026 23:03:29 +0800 (CST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <dsterba@suse.com>, <linux-btrfs@vger.kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBidHJmczogdHJlZS1jaGVja2VyOiByZWplY3Qgb3ZlcnNpemVkIHJvb3QgZHJvcF9sZXZlbA==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BEF3Q6v055732
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Mon, 14 Dec 2026 23:03:30 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B200542.000/4jp3N22Bj5z4xPSr

From: Shao Mingyin <shao.mingyin@zte.com.cn>

check_root_item() validates that drop_level is smaller than
BTRFS_MAX_LEVEL and that a non-zero drop_progress objectid is not
combined with drop_level 0, but it never checks drop_level against the
level of the root the progress was recorded for.

The two fields are written by btrfs_drop_snapshot() and
merge_reloc_root() as the level of the node the drop progress key
belongs to, so when drop_progress is recorded drop_level is always
between 1 and the root level.  A root item with a larger drop_level
passes the tree checker and is used as a resume point later:

  btrfs_drop_snapshot():
	level = btrfs_root_drop_level(root_item);
	BUG_ON(level == 0);
	...
	level = btrfs_header_level(root->node);
	while (1) {
		btrfs_tree_lock(path->nodes[level]);
		...
		if (level == btrfs_root_drop_level(root_item))
			break;
		...
		level--;
	}

With drop_level larger than the root level the loop never reaches it
and level decrements past 0, so path->nodes[] and path->locks[] are
dereferenced out of bounds.  merge_reloc_root() has the same problem:
it sets path->lowest_level to drop_level, so btrfs_search_slot() stops
at the leaf before reaching it and btrfs_node_key_to_cpu() is called on
a path node that was never read, i.e. a NULL pointer dereference during
relocation recovery at mount time.

Reject such a root item at read time with -EUCLEAN, like the existing
drop_level == 0 check.

Fixes: 259ee7754b67 ("btrfs: tree-checker: Add ROOT_ITEM check")
Cc: stable@vger.kernel.org # 6.1+
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Verified on a fresh image with a corrupted ROOT_ITEM (non-zero
drop_progress and drop_level > root level, leaf checksum recomputed):
  corrupted root item            unpatched                     patched
  FS_TREE root item              mounts                        mount fails -EIO
    drop_level 1 > root level 0
  deleted subvolume root         mounts, then btrfs-cleaner    mount fails -EIO
    refs 0 + orphan item         oopses in btrfs_drop_snapshot()
    drop_level 2 > root level 1  (NULL pointer dereference)

 fs/btrfs/tree-checker.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 40f2355cbb1d..50dd50bb3918 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1443,6 +1443,21 @@ static int check_root_item(struct extent_buffer *leaf, struct btrfs_key *key,
 			    btrfs_disk_key_objectid(&ri.drop_progress));
 		return -EUCLEAN;
 	}
+	/*
+	 * The recorded drop_level is the level of the node the progress key
+	 * was saved for, so it can never be larger than the level of the root
+	 * itself.  btrfs_drop_snapshot() walks down from the root level until
+	 * it reaches drop_level and would run past the bottom of the path
+	 * array (and merge_reloc_root() would look up a node that was never
+	 * read) if a corrupted root item asked for a deeper level.
+	 */
+	if (unlikely(btrfs_disk_key_objectid(&ri.drop_progress) != 0 &&
+		     btrfs_root_drop_level(&ri) > btrfs_root_level(&ri))) {
+		generic_err(leaf, slot,
+			    "invalid root drop_level %u larger than root level %u",
+			    btrfs_root_drop_level(&ri), btrfs_root_level(&ri));
+		return -EUCLEAN;
+	}
 
 	/* Flags check */
 	if (unlikely(btrfs_root_flags(&ri) & ~valid_root_flags)) {
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
-- 
2.27.0
