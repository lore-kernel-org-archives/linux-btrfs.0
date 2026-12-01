Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111860;
	b=Ii+LGzjnWdS46hf0izyEz8ifnn3oaeBtce4tsABMvnERDEN2lmcmqt/nocqc2k93QfsM
	 la0MGmMN0siLkGvdyHitNJ9ITZLwEkGIzuP9Yklk+1E91xjWShbOY5cUSY0GI5uaCC62U
	 /g2YHmAB7C+l23K8SztxWEowkLAPxtHTIWz5VoHqWFYCCSyqXz/ia+PNbqTZvKmFd8jbS
	 cO6tHjyLxIEutDb+BO51Mii/SsjDU5/0KJVOxm5BjpQ0K3l72pUmKLqz9Ct0on+YTP9qN
	 CKqJIX6m0vo2etoh190l1ii6kBJxdUGA+vZOjxGLngPSyAbyuKkI/uzRgQB60tcHc+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111860;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=6dG0c5mIdKMgFsiM1o4KDMsWnFbzBDhCeXFUhJx5Bq4=;
	b=YOuViZh0Sk9Wj9d6VfvhdFk5RueJjMux9iJygjzWnSZEzuh6kOqrIuFKWEI94iSa6g8/
	 1Zr6yDASWe469icUmzXN7s4WtzXjhngl06/+2cCB1Vnc1e+Tydfa1kHIMnX7A1sthwyXq
	 iQggtueoZ5++CCfti5aOKUnTUSEpGMeU0Av6h3vNifsm2zvvI0Rk95+p4sZEBnGDAtFiN
	 eWTO4X7jwIYk96P5kEj3mUmy/larEHNs+Qj3M32NUXAszG+h3CldqXLlUX++4lt0BgKtc
	 bhOqZNqA16FIVYHDNPbWdyu5rkTuzsZDWO0numWiai6eUexlnOtlUh7ixPHNYtJl3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=psrysirR;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=psrysirR;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC3E606A32D
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=psrysirR;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=psrysirR
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id BAFFD223AE
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111857; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6dG0c5mIdKMgFsiM1o4KDMsWnFbzBDhCeXFUhJx5Bq4=;
	b=psrysirR39EnYp+qwIxafmXDSbJ/DK5O5tWJj79SzXWeUpU5vS71qbJBI38QV4oPNW/+6A
	pLcnPJ5FYaLPZnsrHppwy6OqkHt1COtl3POLva23oRLF2hxZb91nCqU8KniNveiJAh6fNi
	8tt95+g0P2CmQudNxYhPZV1RaNLMaPo=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=psrysirR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111857; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6dG0c5mIdKMgFsiM1o4KDMsWnFbzBDhCeXFUhJx5Bq4=;
	b=psrysirR39EnYp+qwIxafmXDSbJ/DK5O5tWJj79SzXWeUpU5vS71qbJBI38QV4oPNW/+6A
	pLcnPJ5FYaLPZnsrHppwy6OqkHt1COtl3POLva23oRLF2hxZb91nCqU8KniNveiJAh6fNi
	8tt95+g0P2CmQudNxYhPZV1RaNLMaPo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9F680134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T15
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:36 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 14/15] btrfs-progs: rust: dump-tree: implement default full tree dump with BFS
Date: Tue,  1 Dec 2026 18:26:49 +1030
Message-ID: <a81ecafa1b2d5fd415a53f26d049a7f266608488.1796111695.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: BAFFD223AE
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	FROM_HAS_DN(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,print_tree.rs:url,suse.com:dkim]
X-Spam-Score: -12.01

Implement the default full tree dump behavior for btrfs-rs inspect-internal
dump-tree when -b is not specified:

- Add dump_tree_bfs() in print_tree.rs using a FIFO queue to dump nodes
  and leaves level-by-level in BFS order, matching C btrfs_print_tree()
- In inspect_dump_tree.rs, dump the root tree, chunk tree, log root tree
  (if present), and all trees recorded in the root tree via search_slot()
  and next_item()
- Update inspect_dump_tree tests to verify default full tree dump
---
 rust/src/cmds/inspect_dump_tree.rs | 236 ++++++++++++++++++++++++-----
 rust/src/print_tree.rs             |  53 ++++++-
 2 files changed, 251 insertions(+), 38 deletions(-)

diff --git a/rust/src/cmds/inspect_dump_tree.rs b/rust/src/cmds/inspect_dump_tree.rs
index b151c21bf596..a8dcdead7c9b 100644
--- a/rust/src/cmds/inspect_dump_tree.rs
+++ b/rust/src/cmds/inspect_dump_tree.rs
@@ -4,13 +4,17 @@ use std::io::{self, BufWriter, Write};
 use std::path::PathBuf;
 
 use btrfs_rs::disk::block;
+use btrfs_rs::disk::consts::objectid;
+use btrfs_rs::disk::{DiskKey, Key, KeyType, RootItem};
+use btrfs_rs::fs::search::{next_item, path_item, search_slot};
 use btrfs_rs::fs::tree_block::{read_tree_block, Check};
 use btrfs_rs::fs::Fs;
 use clap::Args as ClapArgs;
 
 use super::{Failed, Result};
 use crate::messages::error_flushing;
-use crate::print_tree::print_tree;
+use crate::print_tree::{dump_tree_bfs, print_key, print_tree};
+use zerocopy::FromBytes;
 
 #[derive(ClapArgs)]
 #[command(override_usage = "btrfs-rs inspect-internal dump-tree [options] <device>")]
@@ -23,17 +27,170 @@ pub struct Args {
     pub device: PathBuf,
 }
 
+fn tree_prefix(objectid: u64) -> &'static str {
+    match objectid {
+        objectid::ROOT_TREE => "root",
+        objectid::EXTENT_TREE => "extent",
+        objectid::CHUNK_TREE => "chunk",
+        objectid::DEV_TREE => "device",
+        objectid::FS_TREE => "fs",
+        objectid::ROOT_TREE_DIR => "directory",
+        objectid::CSUM_TREE => "checksum",
+        objectid::ORPHAN => "orphan",
+        objectid::TREE_LOG => "log",
+        objectid::TREE_LOG_FIXUP => "log fixup",
+        objectid::TREE_RELOC => "reloc",
+        objectid::DATA_RELOC_TREE => "data reloc",
+        objectid::EXTENT_CSUM => "extent checksum",
+        objectid::QUOTA_TREE => "quota",
+        objectid::UUID_TREE => "uuid",
+        objectid::FREE_SPACE_TREE => "free space",
+        objectid::MULTIPLE => "multiple",
+        objectid::BLOCK_GROUP_TREE => "block group",
+        objectid::RAID_STRIPE_TREE => "raid stripe",
+        _ => "file",
+    }
+}
+
+fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
+    // 1. Root tree
+    if let Err(e) = writeln!(out, "root tree") {
+        return Err(e.into());
+    }
+    if let Err(e) = dump_tree_bfs(
+        out,
+        fs,
+        fs.tree_root.bytenr,
+        &Check {
+            level: Some(fs.tree_root.level),
+            generation: Some(fs.tree_root.generation),
+        },
+    ) {
+        return Err(e.into());
+    }
+
+    // 2. Chunk tree
+    if let Err(e) = writeln!(out, "chunk tree") {
+        return Err(e.into());
+    }
+    if let Err(e) = dump_tree_bfs(
+        out,
+        fs,
+        fs.chunk_root.bytenr,
+        &Check {
+            level: Some(fs.chunk_root.level),
+            generation: Some(fs.chunk_root.generation),
+        },
+    ) {
+        return Err(e.into());
+    }
+
+    // 3. Log root tree (if present in superblock)
+    let log_root = fs.superblock.log_root.get();
+    if log_root != 0 {
+        if let Err(e) = writeln!(out, "log root tree") {
+            return Err(e.into());
+        }
+        if let Err(e) = dump_tree_bfs(
+            out,
+            fs,
+            log_root,
+            &Check {
+                level: Some(fs.superblock.log_root_level),
+                generation: None,
+            },
+        ) {
+            return Err(e.into());
+        }
+    }
+
+    // 4. All trees in the tree of tree roots
+    let key = Key {
+        objectid: 0,
+        r#type: KeyType::ROOT_ITEM,
+        offset: 0,
+    };
+    let (mut path, _) = match search_slot(fs, &fs.tree_root, &key) {
+        Ok(res) => res,
+        Err(e) => {
+            error_flushing(out, format!("cannot read ROOT_ITEM from root tree: {e}"));
+            return Err(Failed);
+        }
+    };
+
+    loop {
+        let item_opt = match path_item(&path) {
+            Ok(item) => item,
+            Err(e) => {
+                error_flushing(out, format!("failed to read item from root tree: {e}"));
+                return Err(Failed);
+            }
+        };
+
+        if let Some((found_key, data)) = item_opt {
+            if found_key.r#type == KeyType::ROOT_ITEM {
+                let Ok((ri, _)) = RootItem::ref_from_prefix(data) else {
+                    error_flushing(
+                        out,
+                        format!(
+                            "bad root item size for key ({} {} {})",
+                            found_key.objectid, found_key.r#type.0, found_key.offset
+                        ),
+                    );
+                    let advanced = match next_item(fs, &mut path) {
+                        Ok(b) => b,
+                        Err(e) => {
+                            error_flushing(out, format!("failed to advance item: {e}"));
+                            return Err(Failed);
+                        }
+                    };
+                    if !advanced {
+                        break;
+                    }
+                    continue;
+                };
+
+                let prefix = tree_prefix(found_key.objectid);
+                if let Err(e) = write!(out, "{prefix} tree key ") {
+                    return Err(e.into());
+                }
+                if let Err(e) = print_key(out, &DiskKey::from(&found_key)) {
+                    return Err(e.into());
+                }
+                if let Err(e) = writeln!(out, " ") {
+                    return Err(e.into());
+                }
+
+                if let Err(e) = dump_tree_bfs(
+                    out,
+                    fs,
+                    ri.bytenr.get(),
+                    &Check {
+                        level: Some(ri.level),
+                        generation: Some(ri.generation.get()),
+                    },
+                ) {
+                    return Err(e.into());
+                }
+            }
+        }
+
+        match next_item(fs, &mut path) {
+            Ok(true) => {}
+            Ok(false) => break,
+            Err(e) => {
+                error_flushing(out, format!("failed to advance item in root tree: {e}"));
+                return Err(Failed);
+            }
+        }
+    }
+
+    Ok(())
+}
+
 pub fn run(args: Args) -> Result {
     let mut out = BufWriter::new(io::stdout().lock());
 
-    if args.block.is_empty() {
-        error_flushing(
-            &mut out,
-            "dumping the whole tree is not supported yet; please specify -b <bytenr>",
-        );
-        return Err(Failed);
-    }
-
     let fs = match Fs::open(&args.device) {
         Ok(fs) => fs,
         Err(e) => {
@@ -45,36 +202,40 @@ pub fn run(args: Args) -> Result {
         }
     };
 
-    let mut blocks = args.block;
-    blocks.sort_unstable();
-    blocks.dedup();
+    if args.block.is_empty() {
+        dump_full_tree(&mut out, &fs)?;
+    } else {
+        let mut blocks = args.block;
+        blocks.sort_unstable();
+        blocks.dedup();
 
-    for bytenr in blocks {
-        let buf = match read_tree_block(&fs, bytenr, &Check::default()) {
-            Ok(buf) => buf,
-            Err(e) => {
+        for bytenr in blocks {
+            let buf = match read_tree_block(&fs, bytenr, &Check::default()) {
+                Ok(buf) => buf,
+                Err(e) => {
+                    error_flushing(
+                        &mut out,
+                        format!("failed to read tree block at {bytenr}: {e}"),
+                    );
+                    return Err(Failed);
+                }
+            };
+
+            let view = match block::parse_block(&buf) {
+                Ok(view) => view,
+                Err(e) => {
+                    error_flushing(&mut out, format!("corrupted tree block at {bytenr}: {e}"));
+                    return Err(Failed);
+                }
+            };
+
+            if let Err(e) = print_tree(&mut out, &fs, &view) {
                 error_flushing(
                     &mut out,
-                    format!("failed to read tree block at {bytenr}: {e}"),
+                    format!("failed to print tree block at {bytenr}: {e}"),
                 );
                 return Err(Failed);
             }
-        };
-
-        let view = match block::parse_block(&buf) {
-            Ok(view) => view,
-            Err(e) => {
-                error_flushing(&mut out, format!("corrupted tree block at {bytenr}: {e}"));
-                return Err(Failed);
-            }
-        };
-
-        if let Err(e) = print_tree(&mut out, &fs, &view) {
-            error_flushing(
-                &mut out,
-                format!("failed to print tree block at {bytenr}: {e}"),
-            );
-            return Err(Failed);
         }
     }
 
@@ -162,7 +323,7 @@ mod tests {
         ptr.key.r#type = KeyType::INODE_ITEM.0;
         ptr.key.offset = 0.into();
         ptr.blockptr = child_bytenr.into();
-        ptr.generation = 6.into();
+        ptr.generation = 5.into();
 
         let mut buf = vec![0u8; NODESIZE];
         buf[..HEADER_SIZE].copy_from_slice(header.as_bytes());
@@ -189,6 +350,7 @@ mod tests {
         sb.chunk_root = CHUNK_ROOT.into();
         sb.chunk_root_generation = 5.into();
         sb.root = node_bytenr.into();
+        sb.root_level = 1;
         sb.generation = 6.into();
         sb.dev_item.devid = 1.into();
 
@@ -229,13 +391,13 @@ mod tests {
     }
 
     #[test]
-    fn dump_tree_without_block_option_is_rejected() {
-        let dev = TestDevice::new("noblock", &device_image_with_node(0x120000));
+    fn dump_tree_default_full_dump_succeeds() {
+        let dev = TestDevice::new("fulldump", &device_image_with_node(0x120000));
         let args = Args {
             block: Vec::new(),
             device: dev.0.clone(),
         };
-        assert!(run(args).is_err());
+        assert!(run(args).is_ok());
     }
 
     #[test]
diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
index fe7c4eb1acbb..7fbc7a775225 100644
--- a/rust/src/print_tree.rs
+++ b/rust/src/print_tree.rs
@@ -1,11 +1,12 @@
 //! Text output of on-disk structures that several commands print, see
 //! `kernel-shared/print-tree.c`.
 
+use std::collections::VecDeque;
 use std::io::{self, Write};
 
 use chrono::{DateTime, Local};
 
-use btrfs_rs::disk::block::{item_data, View};
+use btrfs_rs::disk::block::{self, item_data, View};
 use btrfs_rs::disk::consts::{
     backref_rev, block_group, compat_ro, compress_type, extent_flag, file_extent_type, file_type,
     header_flag, incompat, inode_flag, limits, magic, objectid, root_flag, super_flag,
@@ -17,6 +18,7 @@ use btrfs_rs::disk::{
     QgroupLimitItem, QgroupStatusItem, RaidStride, RootBackup, RootItem, RootRef, SharedDataRef,
     Stripe, SuperBlock, Timespec, TreeBlockInfo, LEGACY_ROOT_ITEM_SIZE,
 };
+use btrfs_rs::fs::tree_block::{read_tree_block, Check};
 use btrfs_rs::fs::Fs;
 use zerocopy::{FromBytes, FromZeros, IntoBytes};
 
@@ -1036,6 +1038,55 @@ pub fn print_tree(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<
     }
 }
 
+/// Dumps an entire tree in BFS order (level by level, left to right).
+/// Mirrors C `bfs_print_children()` / `btrfs_print_tree()` with `BTRFS_PRINT_TREE_BFS`.
+pub fn dump_tree_bfs(
+    out: &mut impl Write,
+    fs: &Fs,
+    root_bytenr: u64,
+    check: &Check,
+) -> io::Result<()> {
+    let mut queue = VecDeque::new();
+    queue.push_back((root_bytenr, *check));
+
+    while let Some((bytenr, check)) = queue.pop_front() {
+        let buf = match read_tree_block(fs, bytenr, &check) {
+            Ok(buf) => buf,
+            Err(e) => {
+                error_flushing(out, format!("failed to read tree block at {bytenr}: {e}"));
+                continue;
+            }
+        };
+
+        let view = match block::parse_block(&buf) {
+            Ok(view) => view,
+            Err(e) => {
+                error_flushing(out, format!("corrupted tree block at {bytenr}: {e}"));
+                continue;
+            }
+        };
+
+        match &view {
+            View::Node { header, ptrs } => {
+                print_node(out, fs, &view)?;
+                for ptr in *ptrs {
+                    queue.push_back((
+                        ptr.blockptr.get(),
+                        Check {
+                            level: Some(header.level - 1),
+                            generation: Some(ptr.generation.get()),
+                        },
+                    ));
+                }
+            }
+            View::Leaf { .. } => {
+                print_leaf(out, fs, &view)?;
+            }
+        }
+    }
+    Ok(())
+}
+
 /// The `bg_flags_to_str()` of print-tree.c, including how it joins the names.
 fn bg_flags_to_str(flags: u64) -> String {
     let mut ret = String::new();
-- 
2.56.1

