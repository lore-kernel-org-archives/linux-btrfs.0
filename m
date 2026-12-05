Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443607;
	b=V5gji5zaZOZnUvpg8nPjga1UnBaKcqRjCBkHVABZu9B+KdjeFDE4Ddr7nxH7+q1b1P1a
	 dE862JFoH2GKCA03Ts/LyKViMg5e/1IjtV7NYmGthJs/v6MpGfZfyIZZqaEZiwb90qg5n
	 3jeA+gLvvfdVQ+2HYegdjqlbH24XEVFDFWnPiIkUx6Mwbi8XyjyzcIns6YZKLD3kwnQHo
	 DkF3SBr4mXwbMbRjfu5mWIim+1Y3KMJ/hFhCX23bpsycEqR0cMMfW3BZ8YZNwnzQ2uYEH
	 BZLnIdv7bNogvzV9NSlb63loO7wGQHoWmNRI7NututnCUX6VpNXgTRRjdLT0WGn582Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443607;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Njvh9hyv7fZf+g48ehcWsIZ8+mECUNCoElqUmBa+GnA=;
	b=vunxI460oEdbIQ3tegp2watB5P2C01IkiOc6M1NF8gVGL2SB01GhktOxokGZoooiZ0aO
	 ai2Q6pJaYdD0J2r3B5r56LTONSV5jXQZ4zgBwScJ8uW7PaJT+K3iMudPucB90RqA7M+bJ
	 JiSNXgrBmXMspdofZ9leVxnOuyUke/AjrNrX1ZKjrjbbCv3/vHZj5R8DHa26eiWsoN1WL
	 bAm55wEFFUEeyYRfcvwHCN21g8vJaHmvZqkmkNeveJJWLS3sSkPwHdSlpMe7IDaHDGTnK
	 iphPVdrJTJ/na+PNxBeWsluciWjIbsQgILGdqpWlWKqds8tHXQam3pgo84nZqH3VKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FA73606A690;
	Sat,  5 Dec 2026 04:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA73606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Njvh9hyv7fZf+g48ehcWsIZ8+mECUNCoElqUmBa+GnA=; b=P2SSakkhWxX0V
	p+/p6qgTh0jvt0Bl+TdGBDyMmSZXscFoNLWH3F6Wh4touO0tkFKCCppOKaCo2Ivs
	JiRjMcKNGIWwajI95F9O8uhDGTij5vpNwyw3gx+fiIDNr2er0fmtgBCrHbRr9lN/
	43j8NTwId4Rx/MOHoeS6wwGytBgTbM=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:8411:b67:b89f:b740:9ffc:43e])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkCWtfvEjRNrj4eRAg--.8942S2;
	Sat, 05 Dec 2026 12:06:29 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: dsterba@suse.com,
	mason@kernel.org
Cc: linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+9b287ab048073bea5a2c@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH] btrfs: grab delalloc inode before dropping lock
Date: Sat,  5 Dec 2026 12:06:25 +0800
Message-Id: <20261205040625.15636-1-26031212468@stu.xidian.edu.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BrQMCkCWtfvEjRNrj4eRAg--.8942S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tFyrKF1kXrWDAw1UGFW8Crg_yoW8ArW3pF
	WxWryDKa95tr1qgF4v93y2gw4093Z2g3y7A398ZF4vvws3Aw1ayrs7tr1UZasIkryIyF1j
	qF45A3WUXa98Cw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9G14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UM28EF7xvwVC2z280aVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr
	0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI2
	0VAGYxC7MxkF7I0En4kS14v26r126r1DMxkIecxEwVCI4VW8XwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxK
	x2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI
	0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7sRifHU3UUUUU==
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUSEWsS2c1VWAAAsk

During transaction cleanup, btrfs_destroy_delalloc_inodes() removes an
inode from the delalloc list while holding root->delalloc_lock, but drops
the lock before calling igrab(). Inode eviction can then clear the
delalloc state and free the inode before igrab() has acquired a reference.

Call igrab() before releasing root->delalloc_lock. This serializes the
reference acquisition with the delalloc cleanup performed during
eviction. Keep page invalidation and iput() after unlocking, as they may
sleep.

Fixes: fe816d0f1d4c ("btrfs: Fix delalloc inodes invalidation during transaction abort")
Reported-by: syzbot+9b287ab048073bea5a2c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9b287ab048073bea5a2c
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 fs/btrfs/disk-io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4470,10 +4470,10 @@ static void btrfs_destroy_delalloc_inodes(struct btrfs_root *root)
 		btrfs_del_delalloc_inode(btrfs_inode);
-		spin_unlock(&root->delalloc_lock);

 		/*
 		 * Make sure we get a live inode and that it'll not disappear
 		 * meanwhile.
 		 */
 		inode = igrab(&btrfs_inode->vfs_inode);
+		spin_unlock(&root->delalloc_lock);
 		if (inode) {
 			unsigned int nofs_flag;
-- 
2.43.0

