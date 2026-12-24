Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.89.151.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089258;
	b=wX59hadEobnXyDzS7b5TBgS8iAPmxMpGyI/f2GF4Tzb5+QwlHdY1Y/vHYfBep8X7G2MF
	 5sep3y8KuYDh2bDxkgVBR+oo+t8Cm6WENp5mZ4St5e6E+YVDXVrEUS+El/36TBm/vGUtX
	 rqEyF63KIFMiLNHOFIOnjmWWNg7zNf5bKz71vlXqeHYn5UV7+Z1sJWb4uweJraqozfQyG
	 y7J2Mc21/c2RXKCjX+RFsB8RMiJqiUasWGdU0tzWrZAp9/rXap8PEUlv4oI33uhgf4ZYT
	 uT+Ov2Ws6QuMVE7GwmokglFNxsl1pVLBvi/fu4DKlOvswwQ7prEuhSPQf7kWpXnd9GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089258;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vSxeDBWpKvce8hKfR1wxxKUVMwiNOe0GGrgApnOAbd8=;
	b=wdA34BItEVXWvOpF1T1VSWQ/eQjyB/zv2PyJRY9IfShZ9Aq8YzOOJTCPrCmOwcQSLeki
	 QpcZl6z/+wrrcKXs9TW4c81CMKP8C+YgmMZerTI3tByvWTDCisv8gL6xeT0wxzj8hapLL
	 iCSKhhaUW1U07H/H7pWUWruwv6ME8XKuYQr3x2x1JCDkO4h2UcZhCHWudP0mjtz22wqsO
	 TSuBaeOQ/LGWkgBE7TYmlz7X+8c4dVgxEjRmkD4P+ZjpOTNjmkQCnfjHanvcgDVMu88bg
	 KyYV/117feA8nBvcD6CvjJJ7EnLxRnpx22DVTP5KpU/gmhgQmoptgwfBTh8Vv+yuq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=159.89.151.119
Received: from zg8tmtu5ljg5lje1ms4xmtka.icoremail.net (zg8tmtu5ljg5lje1ms4xmtka.icoremail.net [159.89.151.119])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32D0F606A31F;
	Thu, 24 Dec 2026 05:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=vSxeDBWpKvce8hKfR1wxxKUVMwiNOe0GGr
	gApnOAbd8=; b=z5NGfUJ7dYBUILE2uQln3FWnOoI4IAsd4K3pscHtC+KQgFdh7Z
	BJGErL4w3eROR2lhwxZp32tUxnqNWnOFiVbbcnUxc5A6grXA6vHMd/A2EVJYjT6B
	amdTqqI/ZAtXgxOCftaiK5matfr9IcjMLxDN4MJc5+RDZ3DRZdTvjrZrA=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:457:1010:1411:4117:45a6:d812:d112])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAmbiEOqixrqz8wAA--.29133S2;
	Thu, 24 Dec 2026 13:13:51 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: dsterba@suse.com
Cc: mason@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH v2] btrfs: keep relocation data inode alive with reloc control
Date: Thu, 24 Dec 2026 13:13:48 +0800
Message-Id: <20261224051348.169473-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222043729.116482-1-26031212468@stu.xidian.edu.cn>
References: <20261222043729.116482-1-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkAmbiEOqixrqz8wAA--.29133S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Jry8ZF4DJF45tF15tF48tFb_yoWfWw45pF
	4fu3WYqF48Jw1qgF1kKa109r4Sgw1kWw47J39Iva97Aw1fAw1Yvay8Cr18ArWYyrZ7Kw4U
	Xr4qv3y8A3WjkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9K14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vEIxC_GrWl42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjTRiMa0UUUUU
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUREWsr3wJOoAACs1

The relocation data inode is used by concurrent COW paths through the
reloc_control. On an error path, btrfs_relocate_block_group() can reach
cleanup while a COW path still holds a reference to the reloc_control,
allowing the inode to be freed while it is still in use.

Wait for existing reloc_control users to finish before dropping the data
inode. Serialize reference drops and completion notification so the last
user does not access the reloc_control after waking the owner. Keep
relocation active until the synchronous inode cleanup is complete.

Also protect relocation-root lookups and snapshot preparation with
reloc_control references. Grab a relocation root while holding the mapping
lock, and pass the held reloc_control reference to the root-update helper.
The transaction-side check only samples whether relocation is active, so
mark that lockless pointer read explicitly.

Fixes: ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure with concurrent COW")
Reported-by: syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c435d32981ccbda358da
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 fs/btrfs/relocation.c  | 103 +++++++++++++++++++++++++++++++++++++-----------
 fs/btrfs/transaction.c |   3 +
 2 files changed, 81 insertions(+), 25 deletions(-)

Changes in v2:
- Replace the refcount wait with a lock and completion handshake.
- Protect remaining relocation-control lookups and acquire relocation-root
  references while holding the mapping lock.
- Mark the transaction-side lockless relocation-state sample explicitly.

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 630a7ad..bd6a40b 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -7,9 +7,11 @@
 #include <linux/pagemap.h>
 #include <linux/writeback.h>
 #include <linux/blkdev.h>
+#include <linux/completion.h>
 #include <linux/rbtree.h>
 #include <linux/slab.h>
 #include <linux/error-injection.h>
+#include <linux/spinlock.h>
 #include "ctree.h"
 #include "disk-io.h"
 #include "transaction.h"
@@ -180,6 +182,10 @@ struct reloc_control {
 	bool found_file_extent;
 
 	refcount_t refs;
+	/* Serializes ref drops with the users_done notification. */
+	spinlock_t refs_lock;
+	struct completion users_done;
+	bool wait_for_users;
 };
 
 static struct reloc_control *get_reloc_control(struct btrfs_fs_info *fs_info)
@@ -211,23 +217,53 @@ static noinline_for_stack void free_reloc_roots(struct list_head *list)
 
 static void put_reloc_control(struct reloc_control *rc)
 {
-	if (refcount_dec_and_test(&rc->refs)) {
-		struct mapping_node *node, *tmp;
+	struct mapping_node *node, *tmp;
+	unsigned long flags;
+	bool free_rc;
+
+	spin_lock_irqsave(&rc->refs_lock, flags);
+	free_rc = refcount_dec_and_test(&rc->refs);
+	if (!free_rc && rc->wait_for_users &&
+	    refcount_read(&rc->refs) == 1)
+		complete(&rc->users_done);
+	spin_unlock_irqrestore(&rc->refs_lock, flags);
+
+	if (!free_rc)
+		return;
 
-		if (rc->extent_root)
-			ASSERT(rc->extent_root->fs_info->reloc_ctl != rc);
+	if (rc->extent_root)
+		ASSERT(rc->extent_root->fs_info->reloc_ctl != rc);
 
-		free_reloc_roots(&rc->reloc_roots);
-		rbtree_postorder_for_each_entry_safe(node, tmp,
-						     &rc->reloc_root_tree.rb_root,
-						     rb_node)
-			kfree(node);
+	free_reloc_roots(&rc->reloc_roots);
+	rbtree_postorder_for_each_entry_safe(node, tmp,
+					     &rc->reloc_root_tree.rb_root,
+					     rb_node)
+		kfree(node);
 
-		if (rc->block_group)
-			btrfs_put_block_group(rc->block_group);
+	if (rc->block_group)
+		btrfs_put_block_group(rc->block_group);
 
-		kfree(rc);
-	}
+	kfree(rc);
+}
+
+static void wait_reloc_control_users(struct reloc_control *rc)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&rc->refs_lock, flags);
+	rc->wait_for_users = true;
+	if (refcount_read(&rc->refs) == 1)
+		complete(&rc->users_done);
+	spin_unlock_irqrestore(&rc->refs_lock, flags);
+
+	wait_for_completion(&rc->users_done);
+
+	/*
+	 * The final user completes users_done while holding refs_lock. Reacquire
+	 * it to ensure that user has finished accessing @rc.
+	 */
+	spin_lock_irqsave(&rc->refs_lock, flags);
+	spin_unlock_irqrestore(&rc->refs_lock, flags);
 }
 
 /* Helper to delete the 'address of tree root -> reloc tree' mapping. */
@@ -399,20 +435,24 @@ bool btrfs_should_ignore_reloc_root(const struct btrfs_root *root)
  */
 struct btrfs_root *find_reloc_root(struct btrfs_fs_info *fs_info, u64 bytenr)
 {
-	struct reloc_control *rc = fs_info->reloc_ctl;
+	struct reloc_control *rc = get_reloc_control(fs_info);
 	struct rb_node *rb_node;
 	struct mapping_node *node;
 	struct btrfs_root *root = NULL;
 
-	ASSERT(rc);
+	if (!rc)
+		return NULL;
+
 	spin_lock(&rc->reloc_root_tree.lock);
 	rb_node = rb_simple_search(&rc->reloc_root_tree.rb_root, bytenr);
 	if (rb_node) {
 		node = rb_entry(rb_node, struct mapping_node, rb_node);
-		root = node->data;
+		root = btrfs_grab_root(node->data);
 	}
 	spin_unlock(&rc->reloc_root_tree.lock);
-	return btrfs_grab_root(root);
+	put_reloc_control(rc);
+
+	return root;
 }
 
 /*
@@ -601,12 +641,12 @@ static int __add_reloc_root(struct btrfs_root *root, struct reloc_control *rc)
  * helper to update the 'address of tree root -> reloc tree'
  * mapping
  */
-static int __update_reloc_root(struct btrfs_root *root)
+static int __update_reloc_root(struct reloc_control *rc,
+			       struct btrfs_root *root)
 {
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct rb_node *rb_node;
 	struct mapping_node *node = NULL;
-	struct reloc_control *rc = fs_info->reloc_ctl;
 
 	spin_lock(&rc->reloc_root_tree.lock);
 	rb_node = rb_simple_search(&rc->reloc_root_tree.rb_root,
@@ -849,7 +889,8 @@ int btrfs_update_reloc_root(struct btrfs_trans_handle *trans,
 	}
 
 	if (reloc_root->commit_root != reloc_root->node) {
-		__update_reloc_root(reloc_root);
+		if (rc)
+			__update_reloc_root(rc, reloc_root);
 		btrfs_set_root_node(root_item, reloc_root->node);
 		free_extent_buffer(reloc_root->commit_root);
 		reloc_root->commit_root = btrfs_root_node(reloc_root);
@@ -3947,6 +3988,8 @@ static struct reloc_control *alloc_reloc_control(struct btrfs_fs_info *fs_info)
 	btrfs_backref_init_cache(fs_info, &rc->backref_cache, true);
 	rc->reloc_root_tree.rb_root = RB_ROOT;
 	spin_lock_init(&rc->reloc_root_tree.lock);
+	spin_lock_init(&rc->refs_lock);
+	init_completion(&rc->users_done);
 	btrfs_extent_io_tree_init(fs_info, &rc->processed_blocks, IO_TREE_RELOC_BLOCKS);
 	refcount_set(&rc->refs, 1);
 
@@ -5561,8 +5604,15 @@ int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 out:
 	if (ret && bg_is_ro)
 		btrfs_dec_block_group_ro(rc->block_group);
-	if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
+	if (rc->data_inode) {
+		/*
+		 * The reloc_control is no longer published. Wait for existing
+		 * users to finish before dropping the inode used by COW paths.
+		 */
+		wait_reloc_control_users(rc);
 		iput(rc->data_inode);
+		rc->data_inode = NULL;
+	}
 	btrfs_free_path(path);
 	reloc_chunk_end(fs_info);
 out_put_rc:
@@ -5927,13 +5977,16 @@ void btrfs_reloc_pre_snapshot(struct btrfs_pending_snapshot *pending,
 			      u64 *bytes_to_reserve)
 {
 	struct btrfs_root *root = pending->root;
-	struct reloc_control *rc = root->fs_info->reloc_ctl;
+	struct reloc_control *rc = get_reloc_control(root->fs_info);
 
-	if (!rc || !have_reloc_root(root))
+	if (!rc)
 		return;
 
+	if (!have_reloc_root(root))
+		goto out;
+
 	if (!rc->merge_reloc_tree)
-		return;
+		goto out;
 
 	root = root->reloc_root;
 	BUG_ON(btrfs_root_refs(&root->root_item) == 0);
@@ -5948,6 +6001,8 @@ void btrfs_reloc_pre_snapshot(struct btrfs_pending_snapshot *pending,
 	 * reserve extra space.
 	 */
 	*bytes_to_reserve += rc->nodes_relocated;
+out:
+	put_reloc_control(rc);
 }
 
 /*
diff --git a/fs/btrfs/transaction.c b/fs/btrfs/transaction.c
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -605,7 +605,8 @@ static inline bool need_reserve_reloc_root(struct btrfs_root *root)
 	struct btrfs_fs_info *fs_info = root->fs_info;
 
-	if (!fs_info->reloc_ctl ||
+	/* This only tests whether relocation is active; it does not dereference it. */
+	if (!data_race(READ_ONCE(fs_info->reloc_ctl)) ||
 	    !test_bit(BTRFS_ROOT_SHAREABLE, &root->state) ||
 	    btrfs_root_id(root) == BTRFS_TREE_RELOC_OBJECTID ||
 	    root->reloc_root)
 		return false;

