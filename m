Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111842;
	b=XvIQ4Ajv/ZTZ4h5ROXRaWjcY3dqsDGPwauw/cKDcbi0IXGorS5rcuzehQW4CeWEGjQut
	 949pRRt0qolrFybQhG4N94TeHqk0Jk7tuG+HFUxN2nf4vAVBdNtafcQcIFS6TTcNNWQjI
	 eCA2qYtcLWHkOYXyhjqiMd1Wq4iuzqbwh07W+Yp26DAQffWwKJEqJeheKFRynQPk5hAy2
	 AxoagDQ/M3xy6pB+Q/ga+Kz87+Hbe306BE6fWeFiJkK2JCI/pD7/+bpB7fwJ8NNIUBWTz
	 d0CEGctUg79VDZ/woPXRb5j4PkPVQDoRKA6gFSB3VUyGoyPaCCrbo8k/eTsmkZXGEKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111842;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=9Pa/DK5wq/TO7MjtVsjqK4cH/8poNsJM3osW3i08tB4=;
	b=d2JCmgjj0Sqj72ftAK9x7STevyqTBEcxK9Faj42rGLrFToC/kVWF8bdw0B/hZdz6u+ej
	 sngO805yl7rBneY7Z9nUgiF2uHiG2UurElCZJ+SdmOYN10IeAA+XPzcaILexojRRWEIbX
	 qbnFO3RQVym8zYTx8FX9gleV8Jb5rlXRqpmFo7L758RcFwFWdrG3m0+Fa7ANzUpKMiwiC
	 pz0FaP99jSCMcJPQGicbsHW/zHcc51V7kx/Y+uMhwt95GBkkEGQ2ufA7goHNFVXSVRBLZ
	 CnUBHfPx/F8uPas6zMdGNhBDZwxrR2++VXmqgbS3kZl/ttsr3YG9JGz31143PyhEEdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Vnsh4PVG;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Vnsh4PVG;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B519606A327
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B519606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Vnsh4PVG;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Vnsh4PVG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id E1AF81F78A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111839; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9Pa/DK5wq/TO7MjtVsjqK4cH/8poNsJM3osW3i08tB4=;
	b=Vnsh4PVGaAApvVXL3y42sBsAGJCIPXw3GVwZEP7bA7PrBibUBgP/hL/yS1iq5dktM6+Tty
	kYj+44Ai7UgQ6MOpZrhHpIaTRK2pAVXSaHHotcV8eRhNBCJXFHQeIKCtWQQiyks4j85UjZ
	d8KHFlFVuSs5GF3joB8f/6gpOVRpI6w=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111839; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9Pa/DK5wq/TO7MjtVsjqK4cH/8poNsJM3osW3i08tB4=;
	b=Vnsh4PVGaAApvVXL3y42sBsAGJCIPXw3GVwZEP7bA7PrBibUBgP/hL/yS1iq5dktM6+Tty
	kYj+44Ai7UgQ6MOpZrhHpIaTRK2pAVXSaHHotcV8eRhNBCJXFHQeIKCtWQQiyks4j85UjZ
	d8KHFlFVuSs5GF3joB8f/6gpOVRpI6w=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CB9FA134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T4
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:18 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 03/15] btrfs-progs: rust: disk: add the tree block layout
Date: Tue,  1 Dec 2026 18:26:38 +1030
Message-ID: <23b892e466528e985e7f81a3f4b4ae4707ae095f.1796111695.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796111695.git.wqu@suse.com>
References: <cover.1796111695.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.998];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

Add block::parse_block(), which splits the bytes of a tree block into
the header and the items of a leaf, or the key pointers of a node. It
only checks the sizes, and cannot panic on a corrupted block.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 rust/src/disk/block.rs | 153 +++++++++++++++++++++++++++++++++++++++++
 rust/src/disk/mod.rs   |   8 ++-
 2 files changed, 158 insertions(+), 3 deletions(-)
 create mode 100644 rust/src/disk/block.rs

diff --git a/rust/src/disk/block.rs b/rust/src/disk/block.rs
new file mode 100644
index 000000000000..a096a8613a62
--- /dev/null
+++ b/rust/src/disk/block.rs
@@ -0,0 +1,153 @@
+//! The layout of a tree block: a node or a leaf.
+
+use std::fmt;
+
+use zerocopy::FromBytes;
+
+use crate::disk::{Header, Item, KeyPtr};
+
+/// A tree block split into its parts, borrowing the bytes of the block.
+pub enum View<'a> {
+    Node {
+        header: &'a Header,
+        ptrs: &'a [KeyPtr],
+    },
+    Leaf {
+        header: &'a Header,
+        items: &'a [Item],
+        /// Everything after the header, the `offset` of an item is relative to
+        /// its start.
+        data: &'a [u8],
+    },
+}
+
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+pub enum BlockError {
+    /// Shorter than a header
+    TooShort,
+    /// `nritems` is more than the block can hold
+    TooManyItems,
+    /// The data of an item is not inside the block
+    ItemOutOfRange,
+}
+
+impl fmt::Display for BlockError {
+    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
+        f.write_str(match self {
+            BlockError::TooShort => "block is shorter than a header",
+            BlockError::TooManyItems => "nritems does not fit in the block",
+            BlockError::ItemOutOfRange => "item data is out of the block",
+        })
+    }
+}
+
+impl std::error::Error for BlockError {}
+
+/// Split the bytes of a tree block. Only the sizes are checked: the checksum
+/// and the header fields are for the caller.
+pub fn parse_block(buf: &[u8]) -> Result<View<'_>, BlockError> {
+    let Ok((header, body)) = Header::ref_from_prefix(buf) else {
+        return Err(BlockError::TooShort);
+    };
+    let nritems = header.nritems.get() as usize;
+
+    if header.level == 0 {
+        let Ok((items, _)) = <[Item]>::ref_from_prefix_with_elems(body, nritems) else {
+            return Err(BlockError::TooManyItems);
+        };
+        Ok(View::Leaf {
+            header,
+            items,
+            data: body,
+        })
+    } else {
+        let Ok((ptrs, _)) = <[KeyPtr]>::ref_from_prefix_with_elems(body, nritems) else {
+            return Err(BlockError::TooManyItems);
+        };
+        Ok(View::Node { header, ptrs })
+    }
+}
+
+pub fn header<'a>(view: &View<'a>) -> &'a Header {
+    match view {
+        View::Node { header, .. } | View::Leaf { header, .. } => header,
+    }
+}
+
+/// The data of a leaf item, `data` is the one of the `View`.
+pub fn item_data<'a>(data: &'a [u8], item: &Item) -> Result<&'a [u8], BlockError> {
+    let start = item.offset.get() as usize;
+    let Some(end) = start.checked_add(item.size.get() as usize) else {
+        return Err(BlockError::ItemOutOfRange);
+    };
+    let Some(item_data) = data.get(start..end) else {
+        return Err(BlockError::ItemOutOfRange);
+    };
+    Ok(item_data)
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+    use crate::sizes::*;
+    use zerocopy::{FromZeros, IntoBytes};
+
+    const HEADER_SIZE: usize = size_of::<Header>();
+
+    fn block(level: u8, nritems: u32) -> Vec<u8> {
+        let mut header = Header::new_zeroed();
+        header.level = level;
+        header.nritems = nritems.into();
+
+        let mut buf = vec![0u8; SZ_4K];
+        buf[..HEADER_SIZE].copy_from_slice(header.as_bytes());
+        buf
+    }
+
+    #[test]
+    fn leaf_and_node() {
+        let buf = block(0, 3);
+        let View::Leaf { items, .. } = parse_block(&buf).unwrap() else {
+            panic!("not a leaf");
+        };
+        assert_eq!(items.len(), 3);
+
+        let buf = block(1, 5);
+        let View::Node { ptrs, .. } = parse_block(&buf).unwrap() else {
+            panic!("not a node");
+        };
+        assert_eq!(ptrs.len(), 5);
+    }
+
+    #[test]
+    fn too_short_or_too_many_items() {
+        assert_eq!(parse_block(&[0; 50]).err(), Some(BlockError::TooShort));
+        assert_eq!(
+            parse_block(&block(0, u32::MAX)).err(),
+            Some(BlockError::TooManyItems)
+        );
+        assert_eq!(
+            parse_block(&block(2, 1000)).err(),
+            Some(BlockError::TooManyItems)
+        );
+    }
+
+    #[test]
+    fn item_data_must_be_inside_the_block() {
+        let mut buf = block(0, 1);
+        let mut item = Item::new_zeroed();
+        item.offset = 100.into();
+        item.size = 20.into();
+        buf[HEADER_SIZE..HEADER_SIZE + size_of::<Item>()].copy_from_slice(item.as_bytes());
+
+        let View::Leaf { items, data, .. } = parse_block(&buf).unwrap() else {
+            panic!("not a leaf");
+        };
+        assert_eq!(item_data(data, &items[0]).unwrap().len(), 20);
+
+        let mut bad = Item::new_zeroed();
+        bad.offset = u32::MAX.into();
+        bad.size = u32::MAX.into();
+        assert_eq!(item_data(data, &bad), Err(BlockError::ItemOutOfRange));
+    }
+}
diff --git a/rust/src/disk/mod.rs b/rust/src/disk/mod.rs
index 104ea54b159e..727a652d88cd 100644
--- a/rust/src/disk/mod.rs
+++ b/rust/src/disk/mod.rs
@@ -3,10 +3,11 @@
 //! Plain `#[repr(C)]` structs with little-endian integer fields, mirroring
 //! `kernel-shared/uapi/btrfs_tree.h`, in the same order. Struct and field names
 //! are the C names without the `btrfs_` prefix, in Rust casing. Every struct
-//! has a compile-time size check. There is no I/O and no parsing logic here;
-//! read them with `zerocopy`, e.g. `SuperBlock::ref_from_bytes(buf)`.
+//! has a compile-time size check. There is no I/O; read the structs with
+//! `zerocopy`, e.g. `SuperBlock::ref_from_bytes(buf)`.
 //!
-//! [`csum`] computes the checksums.
+//! [`csum`] computes the checksums and [`block`] splits a tree block into its
+//! header and items.
 //!
 //! Flexible array members (`btrfs_leaf`, `btrfs_node`, `btrfs_stripe_extent`)
 //! have no struct: a leaf is a [`Header`] followed by [`Item`]s, a node a header
@@ -15,6 +16,7 @@
 //! `btrfs_dir_item`, `btrfs_chunk`, ...) follow the fixed part in the item
 //! payload.
 
+pub mod block;
 pub mod btrfs_tree;
 pub mod consts;
 pub mod csum;
-- 
2.56.1

