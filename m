Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111861;
	b=CFHbBz3WCpL4S6JCnJxCcubyo9Ac8Tx5AZzIxBGdiAw8u4MoPICd9hFgpFp/Bkb4IGtZ
	 xSpLz6WyfJmbxwGfENrCszvlxL92W8tfjwqbusGJ61hnJ9O6skvHTRN5Za5aRzbQm/7xk
	 AbetRfgooHUyVp7FwTaC1qa5YqE/niCwR8JaV+MDdgdNJIQDrXYvpb1yQsZjeDEqLxn0q
	 upIViD5AUoKJz83qat50S+XMF/yZVZSPdT9XYwgO5WKULAm6x8Ayhm+ZiCji7CpkMXoCF
	 sizqRFP86LY0yLaejcmPNgqHtppG/Moi5nviPexlfDqOG8IOciq4XNO2Ly0/RQpAPjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111861;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=A9nVGmq1l5D/HuJjXVe3RH5pi7LHcx/Y6j2FpK6RU/o=;
	b=xfC8L0P38HdF154uO9Fofg8cH02qVwjXeOIsoW7oC1UkSSTw3WhJbdMtX3mSGCiwST8X
	 6jZT/OP4DQ1/tUS5x0RHmD01jkB3TBsWZx/V6TBtNAqyNKmj1PuuSy5qUqC+1pj8E/Fld
	 aTFubppL0lUyPTSm6Hg0TtAU5/Y/HKnlXMJyJb+0vx9E5ZvvXrRG8p39/L1+BjCU551Kz
	 U1BOxdLKP+B1eOS4yIsPIKKjBPPOLKQ11arpu4irZC4Aja/4aYESUpnwoLONH1QbsAd9H
	 AdrRFwP76EDK2vzRmhnEDVqcSZFwDR8EP7nXWyTij5KD+y54JjTwcpJwxJ5g92gDSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UB+bjz1u;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UB+bjz1u;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD2B606A327
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD2B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UB+bjz1u;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UB+bjz1u
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5EBDE223AF
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111859; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A9nVGmq1l5D/HuJjXVe3RH5pi7LHcx/Y6j2FpK6RU/o=;
	b=UB+bjz1uREUgYRWtim/s0g0kKaEsfrLKA/0oOXmiBdpRkvQ6/atev+Z7PY78jdg25eR9Fv
	S8WehoE10TwLYDXssSH2KSllplOG6uTpVMPCOl2bKqxo3HAY/rBjR67VQV26QQyea1Rs0I
	dJqLZqytnW+9OreIrP6InsY16/s7fJw=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111859; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A9nVGmq1l5D/HuJjXVe3RH5pi7LHcx/Y6j2FpK6RU/o=;
	b=UB+bjz1uREUgYRWtim/s0g0kKaEsfrLKA/0oOXmiBdpRkvQ6/atev+Z7PY78jdg25eR9Fv
	S8WehoE10TwLYDXssSH2KSllplOG6uTpVMPCOl2bKqxo3HAY/rBjR67VQV26QQyea1Rs0I
	dJqLZqytnW+9OreIrP6InsY16/s7fJw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 43B71134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T16
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:37 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 15/15] btrfs-progs: rust: dump-tree: add -t option to dump specified trees
Date: Tue,  1 Dec 2026 18:26:50 +1030
Message-ID: <1fa46b416cca18378496150e230862fb7de44451.1796111695.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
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

Add the -t / --tree option to btrfs-rs inspect-internal dump-tree:
- Support numerical IDs (decimal and hex) and symbolic tree names (e.g.
  root, chunk, extent, dev, fs, csum, etc.) matching C parse_tree_id()
- Allow specifying -t multiple times, preserving duplicates and dumping
  each specified tree in the order requested
- When -t is specified, bypass full tree dump and dump only the
  specified trees using dump_single_tree()
- Add unit tests for -t single, duplicate, and parse_tree_id cases
---
 rust/src/cmds/inspect_dump_tree.rs | 243 ++++++++++++++++++++++++-----
 1 file changed, 206 insertions(+), 37 deletions(-)

diff --git a/rust/src/cmds/inspect_dump_tree.rs b/rust/src/cmds/inspect_dump_tree.rs
index a8dcdead7c9b..afedbc675247 100644
--- a/rust/src/cmds/inspect_dump_tree.rs
+++ b/rust/src/cmds/inspect_dump_tree.rs
@@ -6,6 +6,7 @@ use std::path::PathBuf;
 use btrfs_rs::disk::block;
 use btrfs_rs::disk::consts::objectid;
 use btrfs_rs::disk::{DiskKey, Key, KeyType, RootItem};
+use btrfs_rs::fs::find_root;
 use btrfs_rs::fs::search::{next_item, path_item, search_slot};
 use btrfs_rs::fs::tree_block::{read_tree_block, Check};
 use btrfs_rs::fs::Fs;
@@ -23,10 +24,67 @@ pub struct Args {
     #[arg(short = 'b', long = "block", action = clap::ArgAction::Append)]
     pub block: Vec<u64>,
 
+    /// dump only trees with the given ID or name (can be specified multiple times)
+    #[arg(
+        short = 't',
+        long = "tree",
+        value_name = "TREE_ID",
+        action = clap::ArgAction::Append,
+        value_parser = parse_tree_id,
+        conflicts_with = "block",
+    )]
+    pub tree: Vec<u64>,
+
     /// device to read
     pub device: PathBuf,
 }
 
+fn parse_tree_id(s: &str) -> std::result::Result<u64, String> {
+    if let Ok(id) = s.parse::<u64>() {
+        return Ok(id);
+    }
+    if let Some(hex) = s.strip_prefix("0x").or_else(|| s.strip_prefix("0X")) {
+        if let Ok(id) = u64::from_str_radix(hex, 16) {
+            return Ok(id);
+        }
+    }
+
+    let mut clean = s.trim().to_uppercase();
+    if let Some(rest) = clean.strip_prefix("BTRFS_") {
+        clean = rest.to_string();
+    }
+    if let Some(rest) = clean.strip_suffix("_OBJECTID") {
+        clean = rest.to_string();
+    }
+    if let Some(rest) = clean.strip_suffix("_TREE") {
+        clean = rest.to_string();
+    }
+
+    match clean.as_str() {
+        "ROOT" => Ok(objectid::ROOT_TREE),
+        "EXTENT" => Ok(objectid::EXTENT_TREE),
+        "CHUNK" => Ok(objectid::CHUNK_TREE),
+        "DEV" | "DEVICE" => Ok(objectid::DEV_TREE),
+        "FS" => Ok(objectid::FS_TREE),
+        "ROOT_TREE_DIR" | "DIRECTORY" => Ok(objectid::ROOT_TREE_DIR),
+        "CSUM" | "CHECKSUM" => Ok(objectid::CSUM_TREE),
+        "ORPHAN" => Ok(objectid::ORPHAN),
+        "TREE_LOG" | "TREE-LOG" | "LOG" => Ok(objectid::TREE_LOG),
+        "TREE_LOG_FIXUP" | "TREE-LOG-FIXUP" | "LOG_FIXUP" | "LOG-FIXUP" => {
+            Ok(objectid::TREE_LOG_FIXUP)
+        }
+        "TREE_RELOC" | "TREE-RELOC" | "RELOC" => Ok(objectid::TREE_RELOC),
+        "DATA_RELOC" | "DATA-RELOC" => Ok(objectid::DATA_RELOC_TREE),
+        "EXTENT_CSUM" => Ok(objectid::EXTENT_CSUM),
+        "QUOTA" => Ok(objectid::QUOTA_TREE),
+        "UUID" => Ok(objectid::UUID_TREE),
+        "FREE_SPACE" | "FREE-SPACE" => Ok(objectid::FREE_SPACE_TREE),
+        "BLOCK_GROUP" | "BLOCK-GROUP" => Ok(objectid::BLOCK_GROUP_TREE),
+        "RAID_STRIPE" | "RAID-STRIPE" => Ok(objectid::RAID_STRIPE_TREE),
+        _ => Err(format!("cannot parse tree id: {s}")),
+    }
+}
+
 fn tree_prefix(objectid: u64) -> &'static str {
     match objectid {
         objectid::ROOT_TREE => "root",
@@ -54,10 +112,8 @@ fn tree_prefix(objectid: u64) -> &'static str {
 
 fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
     // 1. Root tree
-    if let Err(e) = writeln!(out, "root tree") {
-        return Err(e.into());
-    }
-    if let Err(e) = dump_tree_bfs(
+    writeln!(out, "root tree")?;
+    dump_tree_bfs(
         out,
         fs,
         fs.tree_root.bytenr,
@@ -65,15 +121,11 @@ fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
             level: Some(fs.tree_root.level),
             generation: Some(fs.tree_root.generation),
         },
-    ) {
-        return Err(e.into());
-    }
+    )?;
 
     // 2. Chunk tree
-    if let Err(e) = writeln!(out, "chunk tree") {
-        return Err(e.into());
-    }
-    if let Err(e) = dump_tree_bfs(
+    writeln!(out, "chunk tree")?;
+    dump_tree_bfs(
         out,
         fs,
         fs.chunk_root.bytenr,
@@ -81,17 +133,13 @@ fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
             level: Some(fs.chunk_root.level),
             generation: Some(fs.chunk_root.generation),
         },
-    ) {
-        return Err(e.into());
-    }
+    )?;
 
     // 3. Log root tree (if present in superblock)
     let log_root = fs.superblock.log_root.get();
     if log_root != 0 {
-        if let Err(e) = writeln!(out, "log root tree") {
-            return Err(e.into());
-        }
-        if let Err(e) = dump_tree_bfs(
+        writeln!(out, "log root tree")?;
+        dump_tree_bfs(
             out,
             fs,
             log_root,
@@ -99,9 +147,7 @@ fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
                 level: Some(fs.superblock.log_root_level),
                 generation: None,
             },
-        ) {
-            return Err(e.into());
-        }
+        )?;
     }
 
     // 4. All trees in the tree of tree roots
@@ -151,17 +197,11 @@ fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
                 };
 
                 let prefix = tree_prefix(found_key.objectid);
-                if let Err(e) = write!(out, "{prefix} tree key ") {
-                    return Err(e.into());
-                }
-                if let Err(e) = print_key(out, &DiskKey::from(&found_key)) {
-                    return Err(e.into());
-                }
-                if let Err(e) = writeln!(out, " ") {
-                    return Err(e.into());
-                }
+                write!(out, "{prefix} tree key ")?;
+                print_key(out, &DiskKey::from(&found_key))?;
+                writeln!(out, " ")?;
 
-                if let Err(e) = dump_tree_bfs(
+                dump_tree_bfs(
                     out,
                     fs,
                     ri.bytenr.get(),
@@ -169,9 +209,7 @@ fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
                         level: Some(ri.level),
                         generation: Some(ri.generation.get()),
                     },
-                ) {
-                    return Err(e.into());
-                }
+                )?;
             }
         }
 
@@ -188,6 +226,88 @@ fn dump_full_tree(out: &mut impl Write, fs: &Fs) -> Result {
     Ok(())
 }
 
+fn dump_single_tree(out: &mut impl Write, fs: &Fs, tree_id: u64) -> Result {
+    if tree_id == objectid::ROOT_TREE {
+        writeln!(out, "root tree")?;
+        dump_tree_bfs(
+            out,
+            fs,
+            fs.tree_root.bytenr,
+            &Check {
+                level: Some(fs.tree_root.level),
+                generation: Some(fs.tree_root.generation),
+            },
+        )?;
+        return Ok(());
+    }
+
+    if tree_id == objectid::CHUNK_TREE {
+        writeln!(out, "chunk tree")?;
+        dump_tree_bfs(
+            out,
+            fs,
+            fs.chunk_root.bytenr,
+            &Check {
+                level: Some(fs.chunk_root.level),
+                generation: Some(fs.chunk_root.generation),
+            },
+        )?;
+        return Ok(());
+    }
+
+    if tree_id == objectid::TREE_LOG {
+        let log_root = fs.superblock.log_root.get();
+        if log_root == 0 {
+            error_flushing(out, "cannot print log root tree, no log tree");
+            return Err(Failed);
+        }
+        writeln!(out, "log root tree")?;
+        dump_tree_bfs(
+            out,
+            fs,
+            log_root,
+            &Check {
+                level: Some(fs.superblock.log_root_level),
+                generation: None,
+            },
+        )?;
+        return Ok(());
+    }
+
+    let root = match find_root(fs, tree_id) {
+        Ok(Some(root)) => root,
+        Ok(None) => {
+            error_flushing(out, format!("cannot find root for tree {tree_id}"));
+            return Err(Failed);
+        }
+        Err(e) => {
+            error_flushing(
+                out,
+                format!("failed to read root item for tree {tree_id}: {e}"),
+            );
+            return Err(Failed);
+        }
+    };
+
+    let prefix = tree_prefix(tree_id);
+    let disk_key = DiskKey::from(&root.key);
+    write!(out, "{prefix} tree key ")?;
+    print_key(out, &disk_key)?;
+    writeln!(out, " ")?;
+
+    dump_tree_bfs(
+        out,
+        fs,
+        root.bytenr,
+        &Check {
+            level: Some(root.level),
+            generation: Some(root.generation),
+        },
+    )?;
+
+    Ok(())
+}
+
 pub fn run(args: Args) -> Result {
     let mut out = BufWriter::new(io::stdout().lock());
 
@@ -202,9 +322,7 @@ pub fn run(args: Args) -> Result {
         }
     };
 
-    if args.block.is_empty() {
-        dump_full_tree(&mut out, &fs)?;
-    } else {
+    if !args.block.is_empty() {
         let mut blocks = args.block;
         blocks.sort_unstable();
         blocks.dedup();
@@ -237,6 +355,12 @@ pub fn run(args: Args) -> Result {
                 return Err(Failed);
             }
         }
+    } else if !args.tree.is_empty() {
+        for tree_id in args.tree {
+            dump_single_tree(&mut out, &fs, tree_id)?;
+        }
+    } else {
+        dump_full_tree(&mut out, &fs)?;
     }
 
     out.flush()?;
@@ -395,6 +519,7 @@ mod tests {
         let dev = TestDevice::new("fulldump", &device_image_with_node(0x120000));
         let args = Args {
             block: Vec::new(),
+            tree: Vec::new(),
             device: dev.0.clone(),
         };
         assert!(run(args).is_ok());
@@ -406,6 +531,7 @@ mod tests {
         let dev = TestDevice::new("node", &device_image_with_node(node_bytenr));
         let args = Args {
             block: vec![node_bytenr],
+            tree: Vec::new(),
             device: dev.0.clone(),
         };
         assert!(run(args).is_ok());
@@ -417,6 +543,7 @@ mod tests {
         let dev = TestDevice::new("multiple", &device_image_with_node(node_bytenr));
         let args = Args {
             block: vec![node_bytenr, node_bytenr],
+            tree: Vec::new(),
             device: dev.0.clone(),
         };
         assert!(run(args).is_ok());
@@ -428,8 +555,50 @@ mod tests {
         // CHUNK_ROOT is a leaf (level 0) containing CHUNK_ITEM
         let args = Args {
             block: vec![CHUNK_ROOT],
+            tree: Vec::new(),
             device: dev.0.clone(),
         };
         assert!(run(args).is_ok());
     }
+
+    #[test]
+    fn dump_tree_single_tree_option_succeeds() {
+        let dev = TestDevice::new("singletree", &device_image_with_node(0x120000));
+        let args = Args {
+            block: Vec::new(),
+            tree: vec![objectid::CHUNK_TREE],
+            device: dev.0.clone(),
+        };
+        assert!(run(args).is_ok());
+    }
+
+    #[test]
+    fn dump_tree_duplicated_tree_option_succeeds() {
+        let dev = TestDevice::new("duptree", &device_image_with_node(0x120000));
+        let args = Args {
+            block: Vec::new(),
+            tree: vec![objectid::CHUNK_TREE, objectid::CHUNK_TREE],
+            device: dev.0.clone(),
+        };
+        assert!(run(args).is_ok());
+    }
+
+    #[test]
+    fn parse_tree_id_names() {
+        assert_eq!(parse_tree_id("root").unwrap(), objectid::ROOT_TREE);
+        assert_eq!(parse_tree_id("ROOT_TREE").unwrap(), objectid::ROOT_TREE);
+        assert_eq!(
+            parse_tree_id("BTRFS_ROOT_TREE_OBJECTID").unwrap(),
+            objectid::ROOT_TREE
+        );
+        assert_eq!(parse_tree_id("chunk").unwrap(), objectid::CHUNK_TREE);
+        assert_eq!(parse_tree_id("extent").unwrap(), objectid::EXTENT_TREE);
+        assert_eq!(parse_tree_id("device").unwrap(), objectid::DEV_TREE);
+        assert_eq!(parse_tree_id("fs").unwrap(), objectid::FS_TREE);
+        assert_eq!(parse_tree_id("csum").unwrap(), objectid::CSUM_TREE);
+        assert_eq!(parse_tree_id("checksum").unwrap(), objectid::CSUM_TREE);
+        assert_eq!(parse_tree_id("5").unwrap(), 5);
+        assert_eq!(parse_tree_id("0x100").unwrap(), 256);
+        assert!(parse_tree_id("invalid_name").is_err());
+    }
 }
-- 
2.56.1

