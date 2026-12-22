Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.89.151.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914276;
	b=plbD5flq7YHdyPZGFG6qBK9xfsHFKWqoL1nuo1QmYOq0kqI39stJQYJrZasmi2QbWSEL
	 5USrVzXP6JpkOXU/tyw5Y+066bo2tltuiyDPiG14BVOQMxkFO9xZcNE1X0STo4kdHhZOS
	 FsBFG0IwDZrIy6Z4SjX9LH0AxQFnff/NVfsrlyusNvRcytJf1tUfn4SrzvYsMgbgXygwg
	 p5q8HELCPU+6+guUNI2QsLxefW4LRz1nIleELeRhm8ugkiPaIk5UUyaz4H44AMTA4JS4i
	 SfYlsn4W0VMe2J9fhfUd8JNY2DEPZ4T3Plc1MQLIDCGT2edF241A/NXHl6OkpUIV+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914276;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=v+8XxBwbvoHWjX7aEJVZ0ttwhABH8isMr8eWC/SL0Bs=;
	b=GCVmzoLToUuN7HA5ZWqu4MsHry3hAS2HdsaKk5zwo21ezz4o0sIr27C5try6hgbx5Dn4
	 CmOotfw5BrTG+7X40KHrPDA1C7ONgkxUCwUIKiYJGMOzerZjyxdrAVOrMf6WfuSv/ncK5
	 eESsFm1hBKeIU23BAMEma3fSYxlLsftK8xS63+kuklsB3VYYcBBasUcx52p7xlqYuPHZt
	 NGXM4Z4jM1qqzhDiBx4X+HVF2UwWsaojzHCiS/fSK8TpGzfoGzKjcT0SCqtBffUxKGQLR
	 XSgO6C1dcZ8lI+V8RMRrYbDRoxFntVRX5HRwHnVb330DJszBG7NGnCam12ZV9B4S9zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=159.89.151.119
Received: from zg8tmtu5ljg5lje1ms4xmtka.icoremail.net (zg8tmtu5ljg5lje1ms4xmtka.icoremail.net [159.89.151.119])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8460606A31A;
	Tue, 22 Dec 2026 04:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8460606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=v+8XxBwbvo
	HWjX7aEJVZ0ttwhABH8isMr8eWC/SL0Bs=; b=lRjuWwVM+G9eTfh9Ecuzm0gvcF
	/ZvY23AEyW7E/L3VBBPwayELSQNIYMkOTneoDUUVcRgt0pqWV6JnybLXj0lxqDqL
	I/kz1uRRhZDfjXAw7cpl99ZZI1qgpX6zxjtElFHpumoM94Qx9+8FWTY1SL2tG8Lg
	6rQtOk/SlqY2zgQ1Y=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [2408:8670:ae1:0:b7ac:941c:b2eb:8451])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGTQCL_ilrjUUZAA--.10198S2;
	Tue, 22 Dec 2026 12:37:32 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: dsterba@suse.com
Cc: mason@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH] btrfs: keep relocation data inode alive with reloc control
Date: Tue, 22 Dec 2026 12:37:29 +0800
Message-Id: <20261222043729.116482-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BrQMCkDGTQCL_ilrjUUZAA--.10198S2
X-Coremail-Antispam: 1UD129KBjvJXoW7CrWxtFW5uw1DXFykZrW7CFg_yoW8uw4kpF
	srCw1UtayUtr1DKr4kKa1I9w1Sga1kW3y7G390kws7Z3Z3Aw1Fy340vr48uFyqvrZ7ArWj
	vF9Ykr1UXa1DCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwACjI8F5VA0II8E6IAqYI8I648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK6x8JMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUILZcUUUUU
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUPEWspPeJbJgAAs5

The relocation data inode is stored in rc and used by concurrent COW paths
that hold a reference to rc. However, btrfs_relocate_block_group() drops
the inode reference before dropping its reloc_control reference. If
relocation exits with an error while a COW path still holds a reference to
rc, replace_file_extents() can access the freed inode.

Drop rc->data_inode from put_reloc_control() when the final rc reference is
released. This keeps the inode alive until every user holding rc has
finished. Use btrfs_add_delayed_iput() so the final release does not evict
the inode synchronously from a COW or transaction context.

Fixes: ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure with concurrent COW")
Reported-by: syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=c435d32981ccbda358da
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 fs/btrfs/relocation.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 06f144e..c35a175 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -214,6 +214,10 @@ static void put_reloc_control(struct reloc_control *rc)
 	if (refcount_dec_and_test(&rc->refs)) {
 		struct mapping_node *node, *tmp;
 
+		/* Keep data_inode alive until the last reference to @rc is dropped. */
+		if (rc->data_inode)
+			btrfs_add_delayed_iput(BTRFS_I(rc->data_inode));
+
 		if (rc->extent_root)
 			ASSERT(rc->extent_root->fs_info->reloc_ctl != rc);
 
@@ -5560,8 +5564,6 @@ int btrfs_relocate_block_group(struct btrfs_fs_info *fs_info, u64 group_start,
 out:
 	if (ret && bg_is_ro)
 		btrfs_dec_block_group_ro(rc->block_group);
-	if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
-		iput(rc->data_inode);
 	btrfs_free_path(path);
 	reloc_chunk_end(fs_info);
 out_put_rc:

