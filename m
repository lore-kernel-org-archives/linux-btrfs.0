Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111850;
	b=tzhG74jXtut1KAiFPvszoQ2mMYVxnL5LH7ir5j0kbgKI7R5GBv7QTJIlR0NqK6JEzZ+E
	 mtZth4RHhBoaRUFp6kzCILNe5dfCtTCU11+hkE0soDXLpeThkpG/05pWhC2rfwL/ktYyJ
	 JaIeRsUpY1jBbxnv8ouvIeanQdHeZveKTisFBW1UnrY/mWzdfmCcPiOMGBFFxAsk0kKPs
	 KwlaW+Q1k2XwArAtpQwZVcw8BURkrDGFT6OIgVrtjTqugRj9BZUQeNQktO+nmSUHM1Dup
	 Vtnc+fSjuG7L4ve2Isv21ITOZeXIT9itPEWMACWHsaq/2/9VmAgJ/0PrV/McpLJuu6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111850;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Q0Xgecu9rm/7xvrmHk+DmyL0ixSbldvdx8u0n4vtVmY=;
	b=CV02XlSTTh7tONdjVONTnZwANFGOcw34lHigq7YaSaWaE02toSxkI0DzyY3s8F/rS2em
	 IclExuFm261o70yX03jRdkkUpcPv89KZiR7Qhm2k7l4vGoiAi3Yzy8x+ohS1HF6Tjs3tq
	 /2IZZEe/ZDpd/4j1jkvmMEIWx2Rb3zvBwHWSPi9COYzubfaT/Rqq57edPg/V8OhKR4Ydl
	 aDh9iFjZaVE5214cUPb334sO9RB3zbZgepyeTyd9d9btmsCQ+s2FsxlJS9HOAIQDXRUbb
	 1+QqipKpFMpHTmtzS1q7oLuONIQXo9DsV1Jzur8zs1hqIvw+d88VIdzryrAaEiy8JVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dC+zH9Mf;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dC+zH9Mf;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754C9606A336
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754C9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dC+zH9Mf;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dC+zH9Mf
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 0475A1F7C2
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111848; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q0Xgecu9rm/7xvrmHk+DmyL0ixSbldvdx8u0n4vtVmY=;
	b=dC+zH9Mf9u7i5j51pWrDBenJfoBLGePjkwSoE+jZao8d45h2ZwFAX+dd/sqYy/wAOhRS+1
	IaNorMZM2pOU9bMXxPzh6nCkqvWjBSg+0VGJo1sFwUd4N8mJZRD7SxCVL92+4Y7v5ZMJnd
	wFROYRA8t4hemPN7B2hKeHVHhklvSNw=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111848; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q0Xgecu9rm/7xvrmHk+DmyL0ixSbldvdx8u0n4vtVmY=;
	b=dC+zH9Mf9u7i5j51pWrDBenJfoBLGePjkwSoE+jZao8d45h2ZwFAX+dd/sqYy/wAOhRS+1
	IaNorMZM2pOU9bMXxPzh6nCkqvWjBSg+0VGJo1sFwUd4N8mJZRD7SxCVL92+4Y7v5ZMJnd
	wFROYRA8t4hemPN7B2hKeHVHhklvSNw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E3519134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T9
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:26 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 08/15] btrfs-progs: rust: print_tree: add print_leaf and chunk tree items
Date: Tue,  1 Dec 2026 18:26:43 +1030
Message-ID: <3074a58c33554ff3a21284f4994bde1001ea65c4.1796111695.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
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

Implement print_leaf() in print_tree.rs, matching C __btrfs_print_leaf()
from kernel-shared/print-tree.c.

print_leaf() calculates leaf free space as in btrfs_leaf_free_space(),
prints the leaf header with print_header_info(), and formats each item
header. Implement print_dev_item() for DEV_ITEM alongside CHUNK_ITEM.

Update print_tree() to dispatch View::Leaf to print_leaf(), and update
inspect-internal dump-tree test to verify leaf dumping.
---
 rust/src/cmds/inspect_dump_tree.rs |  16 ++-
 rust/src/print_tree.rs             | 200 ++++++++++++++++++++++++++++-
 2 files changed, 203 insertions(+), 13 deletions(-)

diff --git a/rust/src/cmds/inspect_dump_tree.rs b/rust/src/cmds/inspect_dump_tree.rs
index a01e764c4b82..b151c21bf596 100644
--- a/rust/src/cmds/inspect_dump_tree.rs
+++ b/rust/src/cmds/inspect_dump_tree.rs
@@ -86,7 +86,7 @@ pub fn run(args: Args) -> Result {
 mod tests {
     use super::*;
     use btrfs_rs::disk::consts::{block_group, csum_type, limits, magic, objectid, super_offset};
-    use btrfs_rs::disk::{csum, Chunk, DiskKey, Header, Item, KeyPtr, KeyType, SuperBlock};
+    use btrfs_rs::disk::{csum, Chunk, DiskKey, Header, Item, KeyPtr, KeyType, Stripe, SuperBlock};
     use btrfs_rs::sizes::*;
     use zerocopy::{FromZeros, IntoBytes};
 
@@ -103,9 +103,11 @@ mod tests {
         chunk.sector_size = (SZ_4K as u32).into();
         chunk.num_stripes = 1.into();
         chunk.sub_stripes = 1.into();
-        chunk.stripe.devid = 1.into();
-        chunk.stripe.offset = start.into();
-        chunk.as_bytes().to_vec()
+
+        let mut stripe = Stripe::new_zeroed();
+        stripe.devid = 1.into();
+        stripe.offset = start.into();
+        [chunk.as_bytes(), stripe.as_bytes()].concat()
     }
 
     fn chunk_key(start: u64) -> DiskKey {
@@ -259,13 +261,13 @@ mod tests {
     }
 
     #[test]
-    fn dump_tree_leaf_is_rejected_as_unsupported() {
+    fn dump_tree_leaf_succeeds() {
         let dev = TestDevice::new("leaf", &device_image_with_node(0x120000));
-        // CHUNK_ROOT is a leaf (level 0)
+        // CHUNK_ROOT is a leaf (level 0) containing CHUNK_ITEM
         let args = Args {
             block: vec![CHUNK_ROOT],
             device: dev.0.clone(),
         };
-        assert!(run(args).is_err());
+        assert!(run(args).is_ok());
     }
 }
diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
index 3e3df39e7ad4..d4d9eb19503b 100644
--- a/rust/src/print_tree.rs
+++ b/rust/src/print_tree.rs
@@ -3,12 +3,12 @@
 
 use std::io::{self, Write};
 
-use btrfs_rs::disk::block::View;
+use btrfs_rs::disk::block::{item_data, View};
 use btrfs_rs::disk::consts::{
     backref_rev, block_group, compat_ro, header_flag, incompat, limits, magic, objectid, super_flag,
 };
 use btrfs_rs::disk::{
-    csum, Chunk, DiskKey, Header, KeyPtr, KeyType, RootBackup, Stripe, SuperBlock,
+    csum, Chunk, DevItem, DiskKey, Header, KeyPtr, KeyType, RootBackup, Stripe, SuperBlock,
 };
 use btrfs_rs::fs::Fs;
 use zerocopy::{FromBytes, IntoBytes};
@@ -251,14 +251,91 @@ pub fn print_node(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<
     Ok(())
 }
 
+/// `print_dev_item()`, `data` is the item payload.
+pub fn print_dev_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((dev, _)) = DevItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tdev item invalid");
+    };
+    writeln!(
+        out,
+        "\t\tdevid {} total_bytes {} bytes_used {}",
+        dev.devid.get(),
+        dev.total_bytes.get(),
+        dev.bytes_used.get()
+    )?;
+    writeln!(
+        out,
+        "\t\tio_align {} io_width {} sector_size {} type {}",
+        dev.io_align.get(),
+        dev.io_width.get(),
+        dev.sector_size.get(),
+        dev.r#type.get()
+    )?;
+    writeln!(
+        out,
+        "\t\tgeneration {} start_offset {} dev_group {}",
+        dev.generation.get(),
+        dev.start_offset.get(),
+        dev.dev_group.get()
+    )?;
+    writeln!(
+        out,
+        "\t\tseek_speed {} bandwidth {}",
+        dev.seek_speed, dev.bandwidth
+    )?;
+    writeln!(out, "\t\tuuid {}", uuid_unparse(&dev.uuid))?;
+    writeln!(out, "\t\tfsid {}", uuid_unparse(&dev.fsid))
+}
+
+/// `btrfs_print_tree()` / `__btrfs_print_leaf()` for a leaf.
+pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
+    let View::Leaf {
+        header,
+        items,
+        data,
+    } = view
+    else {
+        panic!("print_leaf called on a node");
+    };
+
+    let leaf_data_size = (fs.nodesize as usize).saturating_sub(size_of::<Header>());
+    let free_space = if let Some(last) = items.last() {
+        (last.offset.get() as usize).saturating_sub(std::mem::size_of_val(*items)) as u32
+    } else {
+        leaf_data_size as u32
+    };
+
+    print_header_info(out, header, free_space)?;
+
+    for (i, item) in items.iter().enumerate() {
+        write!(out, "\titem {i} ")?;
+        print_key(out, &item.key)?;
+        writeln!(
+            out,
+            " itemoff {} itemsize {}",
+            item.offset.get(),
+            item.size.get()
+        )?;
+
+        let Ok(item_payload) = item_data(data, item) else {
+            writeln!(out, "\t\titem data out of range")?;
+            continue;
+        };
+
+        match KeyType(item.key.r#type) {
+            KeyType::CHUNK_ITEM => print_chunk_item(out, item_payload)?,
+            KeyType::DEV_ITEM => print_dev_item(out, item_payload)?,
+            _ => {}
+        }
+    }
+    Ok(())
+}
+
 /// `btrfs_print_tree()` for any tree block.
 pub fn print_tree(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
     match view {
         View::Node { .. } => print_node(out, fs, view),
-        View::Leaf { .. } => Err(io::Error::new(
-            io::ErrorKind::Unsupported,
-            "leaf printing is not supported yet",
-        )),
+        View::Leaf { .. } => print_leaf(out, fs, view),
     }
 }
 
@@ -728,6 +805,7 @@ pub fn print_superblock(out: &mut impl Write, sb: &SuperBlock, full: bool) -> io
 mod tests {
     use super::*;
     use btrfs_rs::disk::block;
+    use btrfs_rs::disk::Item;
     use btrfs_rs::sizes::*;
     use zerocopy::FromZeros;
 
@@ -786,4 +864,114 @@ mod tests {
         assert!(output.contains("chunk uuid 33333333-3333-3333-3333-333333333333"));
         assert!(output.contains("\tkey (256 INODE_ITEM 0) block 2097152 gen 42"));
     }
+
+    #[test]
+    fn print_leaf_format() {
+        let mut header = Header::new_zeroed();
+        header.bytenr = (SZ_1M as u64).into();
+        header.level = 0;
+        header.nritems = 2.into();
+        header.generation = 42.into();
+        header.owner = objectid::CHUNK_TREE.into();
+        header.flags = (header_flag::WRITTEN | (1u64 << backref_rev::SHIFT)).into();
+        header.fsid = [0x22; 16];
+        header.chunk_tree_uuid = [0x33; 16];
+
+        let mut dev = DevItem::new_zeroed();
+        dev.devid = 1.into();
+        dev.total_bytes = (SZ_1G as u64).into();
+        dev.bytes_used = (SZ_1M as u64).into();
+        dev.io_align = (SZ_4K as u32).into();
+        dev.io_width = (SZ_4K as u32).into();
+        dev.sector_size = (SZ_4K as u32).into();
+        dev.r#type = 0.into();
+        dev.uuid = [0x44; 16];
+        dev.fsid = [0x22; 16];
+
+        let mut chunk = Chunk::new_zeroed();
+        chunk.length = (SZ_1M as u64).into();
+        chunk.owner = 2.into();
+        chunk.stripe_len = (SZ_64K as u64).into();
+        chunk.r#type = block_group::SYSTEM.into();
+        chunk.num_stripes = 1.into();
+        chunk.sub_stripes = 1.into();
+
+        let mut stripe = Stripe::new_zeroed();
+        stripe.devid = 1.into();
+        stripe.offset = 0.into();
+
+        let dev_bytes = dev.as_bytes();
+        let chunk_bytes = [chunk.as_bytes(), stripe.as_bytes()].concat();
+
+        let mut buf = vec![0u8; SZ_16K];
+        buf[..size_of::<Header>()].copy_from_slice(header.as_bytes());
+
+        let dev_size = dev_bytes.len() as u32;
+        let chunk_size = chunk_bytes.len() as u32;
+
+        let dev_off = (SZ_16K - size_of::<Header>()) as u32 - dev_size;
+        let chunk_off = dev_off - chunk_size;
+
+        let item0 = Item {
+            key: DiskKey {
+                objectid: 1.into(),
+                r#type: KeyType::DEV_ITEM.0,
+                offset: 1.into(),
+            },
+            offset: dev_off.into(),
+            size: dev_size.into(),
+        };
+
+        let item1 = Item {
+            key: DiskKey {
+                objectid: objectid::FIRST_CHUNK_TREE.into(),
+                r#type: KeyType::CHUNK_ITEM.0,
+                offset: (SZ_1M as u64).into(),
+            },
+            offset: chunk_off.into(),
+            size: chunk_size.into(),
+        };
+
+        let items_start = size_of::<Header>();
+        buf[items_start..items_start + size_of::<Item>()].copy_from_slice(item0.as_bytes());
+        buf[items_start + size_of::<Item>()..items_start + 2 * size_of::<Item>()]
+            .copy_from_slice(item1.as_bytes());
+
+        let payload_start = size_of::<Header>() + dev_off as usize;
+        buf[payload_start..payload_start + dev_size as usize].copy_from_slice(dev_bytes);
+        let chunk_payload_start = size_of::<Header>() + chunk_off as usize;
+        buf[chunk_payload_start..chunk_payload_start + chunk_size as usize]
+            .copy_from_slice(&chunk_bytes);
+
+        let view = block::parse_block(&buf).unwrap();
+
+        let mut sb = SuperBlock::new_zeroed();
+        sb.nodesize = (SZ_16K as u32).into();
+        sb.sectorsize = (SZ_4K as u32).into();
+        sb.magic = magic::BTRFS.into();
+
+        let fs = Fs {
+            superblock: Box::new(sb),
+            devices: Vec::new(),
+            chunks: Default::default(),
+            sectorsize: SZ_4K as u32,
+            nodesize: SZ_16K as u32,
+            csum_type: 0,
+            csum_size: 4,
+            metadata_fsid: [0x22; 16],
+            tree_root: btrfs_rs::fs::Root::default(),
+            chunk_root: btrfs_rs::fs::Root::default(),
+        };
+
+        let mut out = Vec::new();
+        print_leaf(&mut out, &fs, &view).unwrap();
+        let output = String::from_utf8(out).unwrap();
+
+        assert!(output.contains("leaf 1048576 items 2 free space"));
+        assert!(output.contains("owner CHUNK_TREE"));
+        assert!(output.contains("\titem 0 key (DEV_ITEMS DEV_ITEM 1)"));
+        assert!(output.contains("devid 1 total_bytes 1073741824 bytes_used 1048576"));
+        assert!(output.contains("\titem 1 key (FIRST_CHUNK_TREE CHUNK_ITEM 1048576)"));
+        assert!(output.contains("length 1048576 owner 2 stripe_len 65536 type SYSTEM"));
+    }
 }
-- 
2.56.1

