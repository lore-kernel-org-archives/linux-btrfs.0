Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654321;
	b=Pq6F7IerM5XhPmQ1Cq6TiHJAmjMBocQQTw5/rl48v1j/Ggb2c346J5YJc78CCXNS6HaU
	 K0z8J2x/2YNrOaP/gKbvJ3it7QnVudSNLtTvYzDH3Y54IEXn2WKHe8aeCcvbnqIzQYzyZ
	 m/RGUz+R/vNsjD6w5QMsXVwtLII1pszIyjFGCO+X4tgJkEFb/1T8e0iIBda+eDfoCLE1z
	 G+jeQE3AOrnGU1WvTqWMwQ8CLkZgTIOcClflvrQEqmJLTos8+tfNOG53oQJqu3V0ukUig
	 gY3FapBhc3+xK//dgNDH3S13bNNtKRnFLpsR3WZwTY80MQvgxyOWDMe9rDNZeBxAHPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654321;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=fbH4/k/U27BGsVP26Yzzp0B4bctSMhNO7yF43ootvSY=;
	b=j6nyT1V6Z5OtSON29AW1B0PNUN1G2DVsabmdnjMjicjS5+0ELAozrufCGAPXKpNTUFpc
	 U7/ab5cPq9nI48A5O9rOCwfR1Yxh4XzcL4Vvpw9jBcj0PDtao8HEK9CkMCdjDUGwaI01a
	 u6wWWtGe9K5/R5R8qML95dGs0gfXlE2v8DE5VbRuJ/U4hV5BNzdgIjzzLyvmjcOCsLkjc
	 7KNTyspd15GdY0fjLBoBtwZ8g4IJ5YZciwfBToSI+OWUNqik5JnULvv8Tt7qtGeF34/S3
	 N7ShlLLPYjta3LhI/Rd15tEdpEtE7m7yOCPl2WZ9PyU3oMSx1RFHOVUUOS9rb7WQfSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b="g4kJVjh/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82D9606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=g4kJVjh/
ARC-Seal: i=1; a=rsa-sha256; t=1796654304; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=EIfnGyWv0yhUh591TT2SEJDXWX95pHPYUBzD9SldrH7Qu/zl3PBBWrwV9fetL70KUhAbthy9Io98wDr5ozicpaJeu+3+LeJNr0tqo4rLaINqG/GNbr4vCupsnq9veolpTjgV6/66bdcPZNGQxxjbs2BjTRjakCRiGLpdpJvEvhc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796654304; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fbH4/k/U27BGsVP26Yzzp0B4bctSMhNO7yF43ootvSY=; 
	b=C6g8QrR/zGou8C32UlTqwGsEArxDj+P32VJsLBErV2PtfkNDuB8TsH9df3RJQ3Kf5UF8Qs/kAQv7EQ+eMpxVhw2TK3ohZEZo7RLZxHtf9GJ559USJi6N2aNivqp8Zluqz1bwnbXdZ3KhTML2GiAIzf0rIRa5W3QBQgZSoLVOQdo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=g4kJVjh/mg4to3hXJjR5WlAa9z+8k1eGvglJkZJSydHPBuplv8Ysv6fvduQG7G7pK7EqFcAsIni+IPGoT96NaPORz5evmYfftObPQrKVZm5wHWzNvHRaUZtXznKqBChZyEYf+CPH/gGTvDMkQn4QNGI+ksuYjuH5EBCIGC8b9nQ=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=fbH4/k/U27BGsVP26Yzzp0B4bctSMhNO7yF43ootvSY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796654301198611.6097028945028;
	Mon, 7 Dec 2026 06:38:21 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: [RFC PATCH 6/6] btrfs: use the metadata allocation profile for remap tree chunks
Date: Mon,  7 Dec 2026 22:38:03 +0800
Message-ID: <5353f547d6e2147dcbe7719d9b617468b2e3e253.1796633338.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <linux-cover.1796633338.git.me@linux.beauty>
References: <linux-cover.1796633338.git.me@linux.beauty>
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
X-ZohoMailClient: External

The remap tree has its own space info, but its blocks are needed to
read the other trees. Allocating a METADATA_REMAP chunk without any
profile bits defaults to SINGLE even when ordinary metadata uses DUP.

Consult the available ordinary metadata profiles when allocating a remap
chunk. A metadata balance already selects remap chunks for relocation.
Honor its target when allocating the replacement and retain the remap
block group type. This also lets a soft metadata conversion upgrade an
existing single-stripe remap tree.

Signed-off-by: Li Chen <me@linux.beauty>
---
 fs/btrfs/block-group.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index d6dff35fcb9d4..c031a85849827 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -84,6 +84,7 @@ static inline bool has_unwritten_metadata(struct btrfs_block_group *block_group)
 static u64 get_restripe_target(const struct btrfs_fs_info *fs_info, u64 flags)
 {
 	const struct btrfs_balance_control *bctl = fs_info->balance_ctl;
+	u64 meta_type = flags & (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_METADATA_REMAP);
 	u64 target = 0;
 
 	if (!bctl)
@@ -95,9 +96,8 @@ static u64 get_restripe_target(const struct btrfs_fs_info *fs_info, u64 flags)
 	} else if (flags & BTRFS_BLOCK_GROUP_SYSTEM &&
 		   bctl->sys.flags & BTRFS_BALANCE_ARGS_CONVERT) {
 		target = BTRFS_BLOCK_GROUP_SYSTEM | bctl->sys.target;
-	} else if (flags & BTRFS_BLOCK_GROUP_METADATA &&
-		   bctl->meta.flags & BTRFS_BALANCE_ARGS_CONVERT) {
-		target = BTRFS_BLOCK_GROUP_METADATA | bctl->meta.target;
+	} else if (meta_type && bctl->meta.flags & BTRFS_BALANCE_ARGS_CONVERT) {
+		target = meta_type | bctl->meta.target;
 	}
 
 	return target;
@@ -174,7 +174,7 @@ u64 btrfs_get_alloc_profile(struct btrfs_fs_info *fs_info, u64 orig_flags)
 			flags |= fs_info->avail_data_alloc_bits;
 		else if (flags & BTRFS_BLOCK_GROUP_SYSTEM)
 			flags |= fs_info->avail_system_alloc_bits;
-		else if (flags & BTRFS_BLOCK_GROUP_METADATA)
+		else if (flags & (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_METADATA_REMAP))
 			flags |= fs_info->avail_metadata_alloc_bits;
 	} while (read_seqretry(&fs_info->profiles_lock, seq));
 
