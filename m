Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693267;
	b=rNKWPvp1W+Rz9kuoItRjSDbMOH0u5f9JQfE0UZ+/8d7UA9HpO72yfq220pK3amza7yNb
	 QSulOaQH9d0qOYx7Q5+CJLpIqEwtwbzdShyRKbHcKtpt2PbvkFNL60U1rNFBLB3kD8ZPv
	 ZAJlSk3GJ8NLVg5Ro9tZML2YNR7EcznUGOlosT1cmHL/ij0fpJ/q0Un+WwRkrEd6IzE7e
	 oQ9/UIMEIDIgIg8+kXXX9ieNqjkncR7CzRFj52VZIFloXaHtWvdDo7TMyHf24WMlbl3Il
	 7afOGc1QoGByQ/s+q7XrMZEgljf4UzqitEmpTiA1jsVOX1DdyVfmWCZNobQV9XIRPjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693267;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rCIsdALMY3+W2ujzUfzuEiOizkRIsy1blRs5H9OQ0SI=;
	b=SjXa4OKYdSd4Vt6WqW9YEdL9beh3Zso4t6Emf+C6PNNLM6MZ11AYT317LX+BihT0diUs
	 z56eBUdYMWgEwo7qAWogNIECVU5kwUQmS2g+2HY3Tu1ytIi6sSYq7derdNgpLGZTZoR2D
	 yfGHWQ7OLcsmXk/v81+ojZMY/wZWiSyE6dxsh8FGOwDDKJZiS8JYGI1t3WAakXjwEwUM5
	 WmqEirKVGoxzNiGp6VX4/D6dwEfd0X2stbvb+rADgRTnRXNnS3KVnHCZ9h4sG5oouGRCa
	 9vNtkbrG2Heh8VfWpbWg9/5JCHt97G25GdkS7oG84Z1X+P2XNDH6RbZgIC2bWziE1jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amkaYtNQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D466B606A333;
	Tue,  8 Dec 2026 01:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amkaYtNQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693267;
	b=gNoCwfgpC7hEFXQiJKcneO4EW9huz9shQzSAQmEYQxbQ5EPNrtxawnbPXeJYjoyu1ZqC
	 nqNOvMLuGef3dNp9pV03aSB3W4tjTtkqQqFZn9350H/lLKKr51fxnKB/BtADGSNnnwNuA
	 Tu7fEHbfn9IFcgf/UOxpFggG8WDlIhkm7cqeIKH22g5g6NDOxRaEge1bjNHqeA/mOFJ8T
	 lp+ghDtfaIYX+kC9HOvbPlCN6xBLMV0E5lwCeQmXLVIAtIRp/lCTGuDrP/FfQhoRayWke
	 5H4fpDZS2AlVeQ38bRXrmFoTQabWe0HjrVQlciUsccuit9NFLnkNcMalS54gzkR1dRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rCIsdALMY3+W2ujzUfzuEiOizkRIsy1blRs5H9OQ0SI=;
	b=wK/yqmUhH9TGiOs4VEIxF2r9UttVs8aGGF0GdiJ1MZJS7r/2/3RDhp1JJnOAxGeKvq4J
	 u4xWB76CI7FWs5aX2qimn3bTtv0Tc00XI6HK/WhVfxPPKelu8iPRQZbHiDscgoHywXzGY
	 L8JYfBPxAfFz7w2XVCbr6OJm/tR6iZtdJD6yEgFtHed/pJgEJ1hZ63d+/SDeG20tarVzs
	 sbyjUD87aaqk6qmLLuPJtFkOWoLtN2spbTiri6PmPC0+kDokp0/zt0gc6RRtGHVYvxXVa
	 DlWMvbCJzifaB9WlNaoNTCLw+453Qu8RmMf3l5XT2Gu3pdnYGWk3wYDvcTP/YkFG8gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE7C21F00936;
	Tue,  8 Dec 2026 01:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693267;
	bh=rCIsdALMY3+W2ujzUfzuEiOizkRIsy1blRs5H9OQ0SI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=amkaYtNQuwAXlyeok+1ZRC6doLSAE420M9NbCrmz1iPgMe5wp/iDY8QluOWZMdkxU
	 tOwgGiAzgGB864O/lrqCeCplYJr38Ki47DZad6PwNeZAgo5Ne0eq/K2n1Mv/w2quZ6
	 /zSFq9nMD8mZNwOrCOGpR8Ev4DUi+NxtSF1zAC5U4nWdAhIidEmepUXcBuZYviZcei
	 q/6oI7o92dTdcB7MqH2jKxmAcx2kGX9svQPYynomFBADCCVKGu1N959KFfS+HMtPg6
	 7JVLI6CD6TWLLSE6Nh5wEjEz9LDdGalLfZABjvHbLZ8y7iuwPvgLfjUx6YeZqx7fs1
	 n4FjCRfDKj1YQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8239B5100E;
	Tue,  8 Dec 2026 01:27:46 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:27:46 +0100
Subject: [PATCH v4] btrfs: update nbytes for every round of
 btrfs_replace_file_extents()
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-btrfs-replace-extents-nbytes-v4-1-97d44bb7ceb1@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QrCMAyF4VcZuTZQh2zqq4gXTZe6imQjqTIZe
 3dbd/kfDt8KxprY4NqsoPxJliYpcTo0EEYvD8Y0lIbWtd2xdT1S1mioPL98YOQls2RDoW9mw0v
 XU4yDc+TPUIhZOablz9/ue9ubnhxyNeuDvDGSegljnXY9TopSaNi2H0ut9SqhAAAA
X-Change-ID: 20261207-btrfs-replace-extents-nbytes-967bffd00ba8
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3067;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ecXUw5by5/+UIXivkhl11PH7xRDvYQc+BlBBQ63MEnw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzxWKHpE/p+/J9f/uyT1tGwRY9nz7rQOfv09hl1lyxvP
 /NMMLM17yhlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEgrYy/E/5kWT9cdkdjg0M
 1c8DsviNb30qF9y0msvrvc8RxaW16TsZGd4X7ao5dme24oGPk6KqnrRvmL+uvq4netb8hUnzr17
 xvcAIAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Since commit 2766ff61762c ("btrfs: update the number of bytes used by
an inode atomically"), btrfs_drop_extents() returns the dropped bytes
in drop_args.bytes_found instead of updating the inode's nbytes itself.

When btrfs_drop_extents() hits -ENOSPC on its block reserve,
btrfs_replace_file_extents() splits the work across several
transactions (rounds), but only decrements nbytes when punching a hole
or inserting an extent. If a reflink or dedupe source starts with a
hole over many destination extents, rounds that end inside the hole
insert nothing and never subtract their dropped bytes. stat() then
reports too many blocks and "btrfs check" reports "nbytes wrong".
Reflinking a source that is a hole except for its last 4 KiB over 3000
separate 4 KiB extents leaves nbytes 2801 blocks too high.

Decrement nbytes also for rounds that drop extents without inserting
one, and clear the round's count once it is accounted for, so the
insertion after the loop only subtracts what its own round dropped.

Fixes: 2766ff61762c ("btrfs: update the number of bytes used by an inode atomically")
Cc: stable@vger.kernel.org # 5.11+
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
This was patch 1 of v3 of "btrfs: fix two nbytes over-counts, do not
split COW direct writes".  The three patches of that series fix
unrelated bugs, so v4 sends them as separate submissions.

The fstests series sent after this patch adds generic/819 for it.  The
test fails without the patch at 16 KiB and 64 KiB node sizes, passes
with it, and passes on XFS.
---
Changes in v4:
- Sent on its own.  No code change from v3.
- Rebased onto for-next c1cd84c09d57.
- Link to v3: https://patch.msgid.link/20261206-btrfs-cow-dio-extent-split-v3-1-cb9e447989c9@proton.me
---
 fs/btrfs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 7dd2a7c9a47..fe57b9d0e40 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -2550,7 +2550,21 @@ int btrfs_replace_file_extents(struct btrfs_inode *inode,
 			extent_info->data_len -= replace_len;
 			extent_info->data_offset += replace_len;
 			extent_info->file_offset += replace_len;
+		} else if (extent_info) {
+			/*
+			 * We only dropped extents before the start of the new
+			 * extent (a clone whose source range starts with a hole)
+			 * and inserted nothing, so decrement the inode's byte
+			 * count here, as it would not be done for this round.
+			 */
+			btrfs_update_inode_bytes(inode, 0, drop_args.bytes_found);
 		}
+		/*
+		 * The bytes dropped in this round are accounted for, so the
+		 * insertion after the loop must not decrement them again if
+		 * this was the last round.
+		 */
+		drop_args.bytes_found = 0;
 
 		/*
 		 * We are releasing our handle on the transaction, balance the

---
base-commit: c1cd84c09d572ac1c202d1b196c48bc7b1b5ca9f
change-id: 20261207-btrfs-replace-extents-nbytes-967bffd00ba8

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


