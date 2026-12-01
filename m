Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111849;
	b=D7Q1c4zW5xAi/tDEiREw2PsW1xgKTSRA8BzlbpdM0c5kVpUY+EYi9axe+BE9Lzu4qsRp
	 6cXAJIn262UxeOSGs3G9+q3QWDFuznveT6AECHV9okeAnSnx4hTCRdD0Tn8Fm8f2+TDOa
	 cpaKrSemdE88vp2foLkZlDXLTDlHDrYHUc9bNjKsseK6LP90S6xAKf4SJVXRbYcdQU4qt
	 sUsal1XCU0VcRMHyK3ohSnQGz3oMQS62ZOchAv66fNqDo2wfDEaAZVPB5tT3YqUmAtO5N
	 /Oa8wz0bZA/D8fOThr0COwBF4P+sCEBtgAXmsGxNOdTrZexuFy0zambIv50fBnsUtNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111849;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=K/nS9/IrYf4op/Bm/97Xv9SgB44tp/xMk2LPlXU9I6c=;
	b=0VpT6avkSMfD3fsyftyU7w+xWiZJ8iIRY4IiASbrc5KsFc7fk8gSKCuOYghNiChKKBv4
	 ZEzlu9ipIWE+dKlocDdFms/9W0ic3D/mKVcRNxU7VOCsNmnFi9x16P2asrkBMJX0kHl6a
	 LWHH1Y1ZmfqlT8fhwaR2x/hdCTvEQDA1uNArbdZrL13ylrkXp4LE6U1BJZvTkHrFjW5QU
	 HHxhn+1E0RBgsgVWk6ZII5Pht8l540aqzI+I/bzIPiu4ELt6ffIMU9YNjsQc8RyV33PUK
	 NB2YRZcFD7Uu//g5AhVWm46wa/noW2GGqJqLoZGLiBswPkQD9DTuP+Q22za4Nvosn1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="NrVt/B0I";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="NrVt/B0I";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB95606A334
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB95606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NrVt/B0I;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=NrVt/B0I
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 676481F78A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111846; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K/nS9/IrYf4op/Bm/97Xv9SgB44tp/xMk2LPlXU9I6c=;
	b=NrVt/B0I+3K33ezVL3z8Qz/JzWEt1zGZco/BTDexaUGEkYPtcpbHEXE9KwPkRd/B7S31Lt
	nfNiou7urXdDCPJWf6CaA4rvgTyKcibgyOkhRgWyZCJuZE6KIwCkiBtXfTK1zb1BwaREYt
	aIUl1qlnsiV8/scNhVbHq0Shc280F+s=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="NrVt/B0I"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111846; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K/nS9/IrYf4op/Bm/97Xv9SgB44tp/xMk2LPlXU9I6c=;
	b=NrVt/B0I+3K33ezVL3z8Qz/JzWEt1zGZco/BTDexaUGEkYPtcpbHEXE9KwPkRd/B7S31Lt
	nfNiou7urXdDCPJWf6CaA4rvgTyKcibgyOkhRgWyZCJuZE6KIwCkiBtXfTK1zb1BwaREYt
	aIUl1qlnsiV8/scNhVbHq0Shc280F+s=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4C6E5134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T8
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:24 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 07/15] btrfs-progs: rust: implement btrfs_print_node in print_tree
Date: Tue,  1 Dec 2026 18:26:42 +1030
Message-ID: <442353961ad819e44cfc205472fe1b96a9a0f1e9.1796111695.git.wqu@suse.com>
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
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 676481F78A

Implement print_node() and print_header_info() in print_tree.rs,
mirroring btrfs_print_tree() from kernel-shared/print-tree.c.

print_node() takes &Fs and a node &View<'_>, computes the free space
using fs.nodesize, formats the node header (bytenr, level, items,
free space, generation, owner, flags, backref revision, and UUIDs),
and formats each KeyPtr entry with print_key().

Also add print_tree() and btrfs-rs inspect-internal dump-tree supporting
-b <bytenr> to dump and verify tree blocks without unused code warnings.
---
 rust/src/cmds/inspect_dump_tree.rs | 271 +++++++++++++++++++++++++++++
 rust/src/cmds/inspect_internal.rs  |   5 +-
 rust/src/cmds/mod.rs               |   1 +
 rust/src/print_tree.rs             | 161 ++++++++++++++++-
 4 files changed, 435 insertions(+), 3 deletions(-)
 create mode 100644 rust/src/cmds/inspect_dump_tree.rs

diff --git a/rust/src/cmds/inspect_dump_tree.rs b/rust/src/cmds/inspect_dump_tree.rs
new file mode 100644
index 000000000000..a01e764c4b82
--- /dev/null
+++ b/rust/src/cmds/inspect_dump_tree.rs
@@ -0,0 +1,271 @@
+//! `btrfs-rs inspect-internal dump-tree`, see `cmds/inspect-dump-tree.c`.
+
+use std::io::{self, BufWriter, Write};
+use std::path::PathBuf;
+
+use btrfs_rs::disk::block;
+use btrfs_rs::fs::tree_block::{read_tree_block, Check};
+use btrfs_rs::fs::Fs;
+use clap::Args as ClapArgs;
+
+use super::{Failed, Result};
+use crate::messages::error_flushing;
+use crate::print_tree::print_tree;
+
+#[derive(ClapArgs)]
+#[command(override_usage = "btrfs-rs inspect-internal dump-tree [options] <device>")]
+pub struct Args {
+    /// specify block bytenr to dump (can be specified multiple times)
+    #[arg(short = 'b', long = "block", action = clap::ArgAction::Append)]
+    pub block: Vec<u64>,
+
+    /// device to read
+    pub device: PathBuf,
+}
+
+pub fn run(args: Args) -> Result {
+    let mut out = BufWriter::new(io::stdout().lock());
+
+    if args.block.is_empty() {
+        error_flushing(
+            &mut out,
+            "dumping the whole tree is not supported yet; please specify -b <bytenr>",
+        );
+        return Err(Failed);
+    }
+
+    let fs = match Fs::open(&args.device) {
+        Ok(fs) => fs,
+        Err(e) => {
+            error_flushing(
+                &mut out,
+                format!("unable to open {}: {e}", args.device.display()),
+            );
+            return Err(Failed);
+        }
+    };
+
+    let mut blocks = args.block;
+    blocks.sort_unstable();
+    blocks.dedup();
+
+    for bytenr in blocks {
+        let buf = match read_tree_block(&fs, bytenr, &Check::default()) {
+            Ok(buf) => buf,
+            Err(e) => {
+                error_flushing(
+                    &mut out,
+                    format!("failed to read tree block at {bytenr}: {e}"),
+                );
+                return Err(Failed);
+            }
+        };
+
+        let view = match block::parse_block(&buf) {
+            Ok(view) => view,
+            Err(e) => {
+                error_flushing(&mut out, format!("corrupted tree block at {bytenr}: {e}"));
+                return Err(Failed);
+            }
+        };
+
+        if let Err(e) = print_tree(&mut out, &fs, &view) {
+            error_flushing(
+                &mut out,
+                format!("failed to print tree block at {bytenr}: {e}"),
+            );
+            return Err(Failed);
+        }
+    }
+
+    out.flush()?;
+    Ok(())
+}
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+    use btrfs_rs::disk::consts::{block_group, csum_type, limits, magic, objectid, super_offset};
+    use btrfs_rs::disk::{csum, Chunk, DiskKey, Header, Item, KeyPtr, KeyType, SuperBlock};
+    use btrfs_rs::sizes::*;
+    use zerocopy::{FromZeros, IntoBytes};
+
+    const CHUNK_ROOT: u64 = 0x110000;
+    const SYSTEM_START: u64 = 0x100000;
+    const NODESIZE: usize = SZ_16K;
+    const HEADER_SIZE: usize = size_of::<Header>();
+
+    fn chunk_item(flags: u64, start: u64) -> Vec<u8> {
+        let mut chunk = Chunk::new_zeroed();
+        chunk.length = (SZ_1M as u64).into();
+        chunk.stripe_len = (SZ_64K as u64).into();
+        chunk.r#type = flags.into();
+        chunk.sector_size = (SZ_4K as u32).into();
+        chunk.num_stripes = 1.into();
+        chunk.sub_stripes = 1.into();
+        chunk.stripe.devid = 1.into();
+        chunk.stripe.offset = start.into();
+        chunk.as_bytes().to_vec()
+    }
+
+    fn chunk_key(start: u64) -> DiskKey {
+        DiskKey {
+            objectid: objectid::FIRST_CHUNK_TREE.into(),
+            r#type: KeyType::CHUNK_ITEM.0,
+            offset: start.into(),
+        }
+    }
+
+    fn chunk_tree_leaf() -> Vec<u8> {
+        let mut header = Header::new_zeroed();
+        header.bytenr = CHUNK_ROOT.into();
+        header.level = 0;
+        header.nritems = 1.into();
+        header.owner = objectid::CHUNK_TREE.into();
+        header.generation = 5.into();
+        header.fsid = [0x11; 16];
+
+        let chunks = [(SYSTEM_START, chunk_item(block_group::SYSTEM, SYSTEM_START))];
+        let mut buf = vec![0u8; NODESIZE];
+        buf[..HEADER_SIZE].copy_from_slice(header.as_bytes());
+
+        let mut data_end = NODESIZE - HEADER_SIZE;
+        for (i, (start, data)) in chunks.iter().enumerate() {
+            data_end -= data.len();
+            let item = Item {
+                key: chunk_key(*start),
+                offset: (data_end as u32).into(),
+                size: (data.len() as u32).into(),
+            };
+            let at = HEADER_SIZE + i * size_of::<Item>();
+            buf[at..at + size_of::<Item>()].copy_from_slice(item.as_bytes());
+            buf[HEADER_SIZE + data_end..][..data.len()].copy_from_slice(data);
+        }
+        let csum = csum::compute(csum_type::CRC32, &buf[limits::CSUM_SIZE..]).unwrap();
+        buf[..limits::CSUM_SIZE].copy_from_slice(&csum);
+        buf
+    }
+
+    fn node_block(bytenr: u64, child_bytenr: u64) -> Vec<u8> {
+        let mut header = Header::new_zeroed();
+        header.bytenr = bytenr.into();
+        header.level = 1;
+        header.nritems = 1.into();
+        header.owner = objectid::FS_TREE.into();
+        header.generation = 6.into();
+        header.fsid = [0x11; 16];
+
+        let mut ptr = KeyPtr::new_zeroed();
+        ptr.key.objectid = 256.into();
+        ptr.key.r#type = KeyType::INODE_ITEM.0;
+        ptr.key.offset = 0.into();
+        ptr.blockptr = child_bytenr.into();
+        ptr.generation = 6.into();
+
+        let mut buf = vec![0u8; NODESIZE];
+        buf[..HEADER_SIZE].copy_from_slice(header.as_bytes());
+        buf[HEADER_SIZE..HEADER_SIZE + size_of::<KeyPtr>()].copy_from_slice(ptr.as_bytes());
+
+        let csum = csum::compute(csum_type::CRC32, &buf[limits::CSUM_SIZE..]).unwrap();
+        buf[..limits::CSUM_SIZE].copy_from_slice(&csum);
+        buf
+    }
+
+    fn device_image_with_node(node_bytenr: u64) -> Vec<u8> {
+        let mut sb = SuperBlock::new_zeroed();
+        sb.bytenr = super_offset(0).into();
+        sb.magic = magic::BTRFS.into();
+        sb.csum_type = csum_type::CRC32.into();
+        sb.fsid = [0x11; 16];
+        sb.dev_item.fsid = [0x11; 16];
+        sb.nodesize = (SZ_16K as u32).into();
+        sb.sectorsize = (SZ_4K as u32).into();
+        sb.stripesize = (SZ_4K as u32).into();
+        sb.total_bytes = (SZ_64M as u64).into();
+        sb.bytes_used = (SZ_1M as u64).into();
+        sb.num_devices = 1.into();
+        sb.chunk_root = CHUNK_ROOT.into();
+        sb.chunk_root_generation = 5.into();
+        sb.root = node_bytenr.into();
+        sb.generation = 6.into();
+        sb.dev_item.devid = 1.into();
+
+        let array = [
+            chunk_key(SYSTEM_START).as_bytes(),
+            &chunk_item(block_group::SYSTEM, SYSTEM_START),
+        ]
+        .concat();
+        sb.sys_chunk_array_size = (array.len() as u32).into();
+        sb.sys_chunk_array[..array.len()].copy_from_slice(&array);
+
+        let csum = csum::compute(csum_type::CRC32, &sb.as_bytes()[limits::CSUM_SIZE..]).unwrap();
+        sb.csum = csum;
+
+        let mut image = vec![0u8; 3 * SZ_1M];
+        image[super_offset(0) as usize..][..SZ_4K].copy_from_slice(sb.as_bytes());
+        image[CHUNK_ROOT as usize..][..NODESIZE].copy_from_slice(&chunk_tree_leaf());
+        image[node_bytenr as usize..][..NODESIZE]
+            .copy_from_slice(&node_block(node_bytenr, CHUNK_ROOT));
+        image
+    }
+
+    struct TestDevice(PathBuf);
+
+    impl TestDevice {
+        fn new(name: &str, image: &[u8]) -> TestDevice {
+            let path = std::env::temp_dir()
+                .join(format!("btrfs-dump-tree-{}-{name}.img", std::process::id()));
+            std::fs::write(&path, image).unwrap();
+            TestDevice(path)
+        }
+    }
+
+    impl Drop for TestDevice {
+        fn drop(&mut self) {
+            let _ = std::fs::remove_file(&self.0);
+        }
+    }
+
+    #[test]
+    fn dump_tree_without_block_option_is_rejected() {
+        let dev = TestDevice::new("noblock", &device_image_with_node(0x120000));
+        let args = Args {
+            block: Vec::new(),
+            device: dev.0.clone(),
+        };
+        assert!(run(args).is_err());
+    }
+
+    #[test]
+    fn dump_tree_node_succeeds() {
+        let node_bytenr = 0x120000;
+        let dev = TestDevice::new("node", &device_image_with_node(node_bytenr));
+        let args = Args {
+            block: vec![node_bytenr],
+            device: dev.0.clone(),
+        };
+        assert!(run(args).is_ok());
+    }
+
+    #[test]
+    fn dump_tree_multiple_blocks_succeeds() {
+        let node_bytenr = 0x120000;
+        let dev = TestDevice::new("multiple", &device_image_with_node(node_bytenr));
+        let args = Args {
+            block: vec![node_bytenr, node_bytenr],
+            device: dev.0.clone(),
+        };
+        assert!(run(args).is_ok());
+    }
+
+    #[test]
+    fn dump_tree_leaf_is_rejected_as_unsupported() {
+        let dev = TestDevice::new("leaf", &device_image_with_node(0x120000));
+        // CHUNK_ROOT is a leaf (level 0)
+        let args = Args {
+            block: vec![CHUNK_ROOT],
+            device: dev.0.clone(),
+        };
+        assert!(run(args).is_err());
+    }
+}
diff --git a/rust/src/cmds/inspect_internal.rs b/rust/src/cmds/inspect_internal.rs
index 617f113c1d0f..a6120e69f11a 100644
--- a/rust/src/cmds/inspect_internal.rs
+++ b/rust/src/cmds/inspect_internal.rs
@@ -2,7 +2,7 @@
 
 use clap::{Args as ClapArgs, Subcommand};
 
-use super::{inspect_dump_super, Result};
+use super::{inspect_dump_super, inspect_dump_tree, Result};
 
 #[derive(ClapArgs)]
 pub struct Args {
@@ -14,10 +14,13 @@ pub struct Args {
 enum Command {
     /// Dump superblock from a device in a textual form
     DumpSuper(inspect_dump_super::Args),
+    /// Dump tree in a textual form
+    DumpTree(inspect_dump_tree::Args),
 }
 
 pub fn run(args: Args) -> Result {
     match args.command {
         Command::DumpSuper(args) => inspect_dump_super::run(args),
+        Command::DumpTree(args) => inspect_dump_tree::run(args),
     }
 }
diff --git a/rust/src/cmds/mod.rs b/rust/src/cmds/mod.rs
index 8b331f6e27ee..5f8ff124c7f9 100644
--- a/rust/src/cmds/mod.rs
+++ b/rust/src/cmds/mod.rs
@@ -5,6 +5,7 @@ use std::io;
 use crate::messages::{error, strerror};
 
 pub mod inspect_dump_super;
+pub mod inspect_dump_tree;
 pub mod inspect_internal;
 
 /// The command has failed and already reported why. The exit status is 1.
diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
index 61ab5549be49..3e3df39e7ad4 100644
--- a/rust/src/print_tree.rs
+++ b/rust/src/print_tree.rs
@@ -3,10 +3,14 @@
 
 use std::io::{self, Write};
 
+use btrfs_rs::disk::block::View;
 use btrfs_rs::disk::consts::{
-    block_group, compat_ro, header_flag, incompat, limits, magic, objectid, super_flag,
+    backref_rev, block_group, compat_ro, header_flag, incompat, limits, magic, objectid, super_flag,
 };
-use btrfs_rs::disk::{csum, Chunk, DiskKey, KeyType, RootBackup, Stripe, SuperBlock};
+use btrfs_rs::disk::{
+    csum, Chunk, DiskKey, Header, KeyPtr, KeyType, RootBackup, Stripe, SuperBlock,
+};
+use btrfs_rs::fs::Fs;
 use zerocopy::{FromBytes, IntoBytes};
 
 use crate::messages::error_flushing;
@@ -169,6 +173,95 @@ pub fn print_key(out: &mut impl Write, key: &DiskKey) -> io::Result<()> {
     }
 }
 
+fn header_flags_to_str(flags: u64) -> String {
+    let mut parts = Vec::new();
+    if flags & header_flag::WRITTEN != 0 {
+        parts.push("WRITTEN");
+    }
+    if flags & header_flag::RELOC != 0 {
+        parts.push("RELOC");
+    }
+    parts.join("|")
+}
+
+pub fn print_header_info(out: &mut impl Write, header: &Header, free_space: u32) -> io::Result<()> {
+    let flags = header.flags.get() & !backref_rev::MASK;
+    let backref_rev = header.flags.get() >> backref_rev::SHIFT;
+    let flags_str = header_flags_to_str(flags);
+    let owner = objectid_string(header.owner.get(), KeyType(0));
+
+    if header.level > 0 {
+        writeln!(
+            out,
+            "node {} level {} items {} free space {} generation {} owner {owner}",
+            header.bytenr.get(),
+            header.level,
+            header.nritems.get(),
+            free_space,
+            header.generation.get(),
+        )?;
+        writeln!(
+            out,
+            "node {} flags 0x{:x}({flags_str}) backref revision {backref_rev}",
+            header.bytenr.get(),
+            flags
+        )?;
+    } else {
+        writeln!(
+            out,
+            "leaf {} items {} free space {} generation {} owner {owner}",
+            header.bytenr.get(),
+            header.nritems.get(),
+            free_space,
+            header.generation.get(),
+        )?;
+        writeln!(
+            out,
+            "leaf {} flags 0x{:x}({flags_str}) backref revision {backref_rev}",
+            header.bytenr.get(),
+            flags
+        )?;
+    }
+    writeln!(out, "fs uuid {}", uuid_unparse(&header.fsid))?;
+    writeln!(out, "chunk uuid {}", uuid_unparse(&header.chunk_tree_uuid))?;
+    Ok(())
+}
+
+/// `btrfs_print_tree()` / `btrfs_print_node()` for a node.
+pub fn print_node(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
+    let View::Node { header, ptrs } = view else {
+        panic!("print_node called on a leaf");
+    };
+
+    let max_ptrs = (fs.nodesize as usize - size_of::<Header>()) / size_of::<KeyPtr>();
+    let free_space = max_ptrs.saturating_sub(ptrs.len()) as u32;
+
+    print_header_info(out, header, free_space)?;
+
+    for ptr in *ptrs {
+        write!(out, "\t")?;
+        print_key(out, &ptr.key)?;
+        writeln!(
+            out,
+            " block {} gen {}",
+            ptr.blockptr.get(),
+            ptr.generation.get()
+        )?;
+    }
+    Ok(())
+}
+
+/// `btrfs_print_tree()` for any tree block.
+pub fn print_tree(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
+    match view {
+        View::Node { .. } => print_node(out, fs, view),
+        View::Leaf { .. } => Err(io::Error::new(
+            io::ErrorKind::Unsupported,
+            "leaf printing is not supported yet",
+        )),
+    }
+}
+
 /// The `bg_flags_to_str()` of print-tree.c, including how it joins the names.
 fn bg_flags_to_str(flags: u64) -> String {
     let mut ret = String::new();
@@ -630,3 +723,67 @@ pub fn print_superblock(out: &mut impl Write, sb: &SuperBlock, full: bool) -> io
     }
     Ok(())
 }
+
+#[cfg(test)]
+mod tests {
+    use super::*;
+    use btrfs_rs::disk::block;
+    use btrfs_rs::sizes::*;
+    use zerocopy::FromZeros;
+
+    #[test]
+    fn print_node_format() {
+        let mut header = Header::new_zeroed();
+        header.bytenr = (SZ_1M as u64).into();
+        header.level = 1;
+        header.nritems = 1.into();
+        header.generation = 42.into();
+        header.owner = objectid::ROOT_TREE.into();
+        header.flags = (header_flag::WRITTEN | (1u64 << backref_rev::SHIFT)).into();
+        header.fsid = [0x22; 16];
+        header.chunk_tree_uuid = [0x33; 16];
+
+        let mut ptr = KeyPtr::new_zeroed();
+        ptr.key.objectid = 256.into();
+        ptr.key.r#type = KeyType::INODE_ITEM.0;
+        ptr.key.offset = 0.into();
+        ptr.blockptr = (2 * SZ_1M as u64).into();
+        ptr.generation = 42.into();
+
+        let mut buf = vec![0u8; SZ_16K];
+        buf[..size_of::<Header>()].copy_from_slice(header.as_bytes());
+        buf[size_of::<Header>()..size_of::<Header>() + size_of::<KeyPtr>()]
+            .copy_from_slice(ptr.as_bytes());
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
+        print_node(&mut out, &fs, &view).unwrap();
+        let output = String::from_utf8(out).unwrap();
+
+        assert!(output.contains("node 1048576 level 1 items 1"));
+        assert!(output.contains("owner ROOT_TREE"));
+        assert!(output.contains("flags 0x1(WRITTEN) backref revision 1"));
+        assert!(output.contains("fs uuid 22222222-2222-2222-2222-222222222222"));
+        assert!(output.contains("chunk uuid 33333333-3333-3333-3333-333333333333"));
+        assert!(output.contains("\tkey (256 INODE_ITEM 0) block 2097152 gen 42"));
+    }
+}
-- 
2.56.1

