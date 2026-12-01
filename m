Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111853;
	b=qEuRSm4G/RUQGMqymhZdLQA7C/qHoPhafE6YkIY3OrPmK8wmQ7j/RK82mqKqNX5sQwza
	 U0SLlkn3IB1dUxRq8hw9AzMeQ+vHOPcS+4B9i6NDqn/AW5P5T5dYafwGz5HHDx78KPU/6
	 u2Pbnx2BAF8EWNc5+aZJORPiLHFjkKxtov2lAFk7fL6hkFfRxPTLcV7D+GXYhRHzyamlV
	 t9ySXmB6cvwFWwZE5lyyEbsbjPGZoYGI5FR0+CwPsyHSdcc7eEZBQ0sXtRcA3xVVOg0+h
	 Q217M56H6R2bAIyJBJv32a3WKXwdpVMhpOKdO1g2cYkJXZMe16VBcWyAZFlgfUi5P/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111853;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=9Dt/3qpHW7xi4D8O3KdgOVnxGrzRdfs1gfYTmVWuvaQ=;
	b=VP8YI5CAvGlNKEVqmlTmMrTFh2JcPsZ9qXQSelTxTt6l16593PSPoRiHnqM/D2dGARZ0
	 7PgxnNE2x97o+oB51sNqvLSA7ssYKfnYJdxSsY2Fe+E4K5T2YZGMQofP3k7i6ctt6D1lj
	 f51LLV0KZFJTIH0L/NtDzi9jmCNdVqGgBOUSSAUG6KWd9m4WD8ud0t86XiIAFMS9dVwcI
	 C9T2ZbVGEAxlxnxzaDenkgcbv3jqMR6l3bso4lBF+PwVOnYEcJcuSlWxH+Z/l71p2gIxB
	 m2D+ifjJboEDFcu9tM7frPGkkA4y6po5QyX6EXtez9Quexl+/QxdTdM0oF63EuaoNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=H5H+bqwc;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UY3E5hT3;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CFF606A32F
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=H5H+bqwc;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=UY3E5hT3
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A0CE1223AE
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111851; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9Dt/3qpHW7xi4D8O3KdgOVnxGrzRdfs1gfYTmVWuvaQ=;
	b=H5H+bqwcisCgKSFZnwh4PbJTgWK8Ej8ptAQP8OoFkLhZhljoXNuqvbGONj8UXWDz2WQxRk
	iirjpxilX3MFmgdEpAkQE4588yrYyOz+ruK5+KWZlH4QKco9eHUmoRHbMpUDKcVdKveYKQ
	FZkbwy4/IXv3N80vnu7xzDjlZsohWVY=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111849; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9Dt/3qpHW7xi4D8O3KdgOVnxGrzRdfs1gfYTmVWuvaQ=;
	b=UY3E5hT3h6h4PYru5CChbf0zkcfLkfcIZf3nuogZKnYe6TYhUY6JPPTiWdCXcf4gv82ERc
	nQNw6L3o2F2n/2irrFLy5Qhl56Sc6QuKYF20pdeLklmMO1PdHP/2s68WvFDfhtAGF4BTdf
	dyx9K6bs66wdBgeLkzaWOCEGT+TUOHQ=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8612B134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T10
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:28 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 09/15] btrfs-progs: rust: print_tree: add subvolume tree items
Date: Tue,  1 Dec 2026 18:26:44 +1030
Message-ID: <d750c1b67e747160e37f83172f0417acad5ca0f6.1796111695.git.wqu@suse.com>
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
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_TLS_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-btrfs@vger.kernel.org];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[print_tree.rs:url,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.80

Implement printing functions in print_tree.rs for items that reside
in subvolume and filesystem trees:
- INODE_ITEM: print_inode_item()
- INODE_REF: print_inode_ref_item()
- INODE_EXTREF: print_inode_extref_item()
- DIR_ITEM, DIR_INDEX, XATTR_ITEM: print_dir_item()
- EXTENT_DATA: print_file_extent_item() (inline, regular, prealloc)
- DIR_LOG_ITEM, DIR_LOG_INDEX: print_dir_log_item()
---
 rust/Cargo.lock        | 121 +++++++++++++++
 rust/Cargo.toml        |   1 +
 rust/src/print_tree.rs | 333 ++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 453 insertions(+), 2 deletions(-)

diff --git a/rust/Cargo.lock b/rust/Cargo.lock
index 54b2db544fab..eff88bba3923 100644
--- a/rust/Cargo.lock
+++ b/rust/Cargo.lock
@@ -11,6 +11,15 @@ dependencies = [
  "memchr",
 ]
 
+[[package]]
+name = "android_system_properties"
+version = "0.1.6"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "ae221649c9976a6f6c56ae1facf410f3ddb33cc661c4b7b61020a912d4237fbc"
+dependencies = [
+ "libc",
+]
+
 [[package]]
 name = "anstream"
 version = "1.0.0"
@@ -61,6 +70,12 @@ dependencies = [
  "windows-sys",
 ]
 
+[[package]]
+name = "autocfg"
+version = "1.5.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f2032f911046de80f0a198e0901378627c33f59ea0ac00e363d481118bd70a53"
+
 [[package]]
 name = "bindgen"
 version = "0.72.1"
@@ -110,6 +125,7 @@ name = "btrfs-rs"
 version = "0.0.0"
 dependencies = [
  "blake2",
+ "chrono",
  "clap",
  "crc32c",
  "libblkid-rs",
@@ -149,6 +165,19 @@ version = "1.0.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "4e7648175b45a9a48536d676f68d918270699102aa8dab5496df06904c914600"
 
+[[package]]
+name = "chrono"
+version = "0.4.45"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "1aa79e62e7697b8e29b513a68abacf485adcd1fe8284a4316c5ae868e6633327"
+dependencies = [
+ "iana-time-zone",
+ "js-sys",
+ "num-traits",
+ "wasm-bindgen",
+ "windows-link",
+]
+
 [[package]]
 name = "clang-sys"
 version = "1.9.1"
@@ -206,6 +235,12 @@ version = "1.0.5"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "1d07550c9036bf2ae0c684c4297d503f838287c83c53686d05370d0e139ae570"
 
+[[package]]
+name = "core-foundation-sys"
+version = "0.8.7"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "773648b94d0e5d620f64f280777445740e61fe701025087ec8b57f45c791888b"
+
 [[package]]
 name = "cpufeatures"
 version = "0.2.17"
@@ -303,6 +338,30 @@ version = "0.5.0"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "2304e00983f87ffb38b55b444b5e3b60a884b5d30c0fca7d82fe33449bbe55ea"
 
+[[package]]
+name = "iana-time-zone"
+version = "0.1.65"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "e31bc9ad994ba00e440a8aa5c9ef0ec67d5cb5e5cb0cc7f8b744a35b389cc470"
+dependencies = [
+ "android_system_properties",
+ "core-foundation-sys",
+ "iana-time-zone-haiku",
+ "js-sys",
+ "log",
+ "wasm-bindgen",
+ "windows-core",
+]
+
+[[package]]
+name = "iana-time-zone-haiku"
+version = "0.1.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f31827a206f56af32e590ba56d5d2d085f558508192593743f16b2306495269f"
+dependencies = [
+ "cc",
+]
+
 [[package]]
 name = "is_terminal_polyfill"
 version = "1.70.2"
@@ -396,6 +455,15 @@ dependencies = [
  "minimal-lexical",
 ]
 
+[[package]]
+name = "num-traits"
+version = "0.2.19"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "071dfc062690e90b734c0b2273ce72ad0ffa95f0c74596bc250dcfd960262841"
+dependencies = [
+ "autocfg",
+]
+
 [[package]]
 name = "once_cell_polyfill"
 version = "1.70.2"
@@ -639,12 +707,65 @@ dependencies = [
  "unicode-ident",
 ]
 
+[[package]]
+name = "windows-core"
+version = "0.62.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "b8e83a14d34d0623b51dce9581199302a221863196a1dde71a7663a4c2be9deb"
+dependencies = [
+ "windows-implement",
+ "windows-interface",
+ "windows-link",
+ "windows-result",
+ "windows-strings",
+]
+
+[[package]]
+name = "windows-implement"
+version = "0.60.2"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "053e2e040ab57b9dc951b72c264860db7eb3b0200ba345b4e4c3b14f67855ddf"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+]
+
+[[package]]
+name = "windows-interface"
+version = "0.59.3"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "3f316c4a2570ba26bbec722032c4099d8c8bc095efccdc15688708623367e358"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn 2.0.119",
+]
+
 [[package]]
 name = "windows-link"
 version = "0.2.1"
 source = "registry+https://github.com/rust-lang/crates.io-index"
 checksum = "f0805222e57f7521d6a62e36fa9163bc891acd422f971defe97d64e70d0a4fe5"
 
+[[package]]
+name = "windows-result"
+version = "0.4.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7781fa89eaf60850ac3d2da7af8e5242a5ea78d1a11c49bf2910bb5a73853eb5"
+dependencies = [
+ "windows-link",
+]
+
+[[package]]
+name = "windows-strings"
+version = "0.5.1"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "7837d08f69c77cf6b07689544538e017c1bfcf57e34b4c0ff58e6c2cd3b37091"
+dependencies = [
+ "windows-link",
+]
+
 [[package]]
 name = "windows-sys"
 version = "0.61.2"
diff --git a/rust/Cargo.toml b/rust/Cargo.toml
index c253623fe1e6..99fe82eed569 100644
--- a/rust/Cargo.toml
+++ b/rust/Cargo.toml
@@ -13,4 +13,5 @@ crc32c = "0.6"
 xxhash-rust = { version = "0.8", features = ["xxh64"] }
 sha2 = "0.10"
 blake2 = "0.10"
+chrono = "0.4"
 libblkid-rs = "0.4.2"
diff --git a/rust/src/print_tree.rs b/rust/src/print_tree.rs
index d4d9eb19503b..fc6a6bd8507f 100644
--- a/rust/src/print_tree.rs
+++ b/rust/src/print_tree.rs
@@ -3,12 +3,16 @@
 
 use std::io::{self, Write};
 
+use chrono::{DateTime, Local};
+
 use btrfs_rs::disk::block::{item_data, View};
 use btrfs_rs::disk::consts::{
-    backref_rev, block_group, compat_ro, header_flag, incompat, limits, magic, objectid, super_flag,
+    backref_rev, block_group, compat_ro, compress_type, file_extent_type, file_type, header_flag,
+    incompat, inode_flag, limits, magic, objectid, super_flag,
 };
 use btrfs_rs::disk::{
-    csum, Chunk, DevItem, DiskKey, Header, KeyPtr, KeyType, RootBackup, Stripe, SuperBlock,
+    csum, Chunk, DevItem, DirItem, DirLogItem, DiskKey, FileExtentItem, Header, InodeExtref,
+    InodeItem, InodeRef, KeyPtr, KeyType, RootBackup, Stripe, SuperBlock, Timespec,
 };
 use btrfs_rs::fs::Fs;
 use zerocopy::{FromBytes, IntoBytes};
@@ -287,6 +291,279 @@ pub fn print_dev_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
     writeln!(out, "\t\tfsid {}", uuid_unparse(&dev.fsid))
 }
 
+fn print_escaped_name(out: &mut impl Write, name: &[u8]) -> io::Result<()> {
+    for &b in name {
+        if (0x20..0x7f).contains(&b) && b != b'\\' {
+            write!(out, "{}", b as char)?;
+        } else {
+            write!(out, "\\x{b:02x}")?;
+        }
+    }
+    Ok(())
+}
+
+fn print_timespec(out: &mut impl Write, prefix: &str, timespec: &Timespec) -> io::Result<()> {
+    let sec = timespec.sec.get() as i64;
+    let nsec = timespec.nsec.get();
+    match DateTime::from_timestamp(sec, nsec) {
+        Some(dt) => {
+            let local_dt: DateTime<Local> = DateTime::from(dt);
+            writeln!(
+                out,
+                "{prefix}{sec}.{nsec} ({})",
+                local_dt.format("%Y-%m-%d %H:%M:%S")
+            )
+        }
+        None => writeln!(out, "{prefix}{sec}.{nsec}"),
+    }
+}
+
+fn inode_flags_to_str(flags: u64) -> String {
+    if flags == 0 {
+        return "none".to_string();
+    }
+    let names = [
+        (inode_flag::NODATASUM, "NODATASUM"),
+        (inode_flag::NODATACOW, "NODATACOW"),
+        (inode_flag::READONLY, "READONLY"),
+        (inode_flag::NOCOMPRESS, "NOCOMPRESS"),
+        (inode_flag::PREALLOC, "PREALLOC"),
+        (inode_flag::SYNC, "SYNC"),
+        (inode_flag::IMMUTABLE, "IMMUTABLE"),
+        (inode_flag::APPEND, "APPEND"),
+        (inode_flag::NODUMP, "NODUMP"),
+        (inode_flag::NOATIME, "NOATIME"),
+        (inode_flag::DIRSYNC, "DIRSYNC"),
+        (inode_flag::COMPRESS, "COMPRESS"),
+        (inode_flag::ENCRYPT, "ENCRYPT"),
+    ];
+    let mut parts = Vec::new();
+    for (bit, name) in names {
+        if flags & bit != 0 {
+            parts.push(name);
+        }
+    }
+    if parts.is_empty() {
+        format!("unknown flag: 0x{flags:x}")
+    } else {
+        parts.join("|")
+    }
+}
+
+/// `print_inode_item()`
+pub fn print_inode_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((item, _)) = InodeItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tinode item invalid");
+    };
+    let flags = item.flags.get();
+    let flags_str = inode_flags_to_str(flags);
+    writeln!(
+        out,
+        "\t\tgeneration {} transid {} size {} nbytes {}",
+        item.generation.get(),
+        item.transid.get(),
+        item.size.get(),
+        item.nbytes.get()
+    )?;
+    writeln!(
+        out,
+        "\t\tblock group {} mode {:o} links {} uid {} gid {} rdev {}",
+        item.block_group.get(),
+        item.mode.get(),
+        item.nlink.get(),
+        item.uid.get(),
+        item.gid.get(),
+        item.rdev.get()
+    )?;
+    writeln!(
+        out,
+        "\t\tsequence {} flags 0x{:x}({flags_str})",
+        item.sequence.get(),
+        flags
+    )?;
+    print_timespec(out, "\t\tatime ", &item.atime)?;
+    print_timespec(out, "\t\tctime ", &item.ctime)?;
+    print_timespec(out, "\t\tmtime ", &item.mtime)?;
+    print_timespec(out, "\t\totime ", &item.otime)
+}
+
+/// `print_inode_ref_item()`
+pub fn print_inode_ref_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let mut offset = 0;
+    while offset < data.len() {
+        let Ok((ref_item, rest)) = InodeRef::ref_from_prefix(&data[offset..]) else {
+            break;
+        };
+        let name_len = ref_item.name_len.get() as usize;
+        let name = rest.get(..name_len).unwrap_or(&[]);
+        write!(
+            out,
+            "\t\tindex {} namelen {name_len} name: ",
+            ref_item.index.get()
+        )?;
+        print_escaped_name(out, name)?;
+        writeln!(out)?;
+        offset += size_of::<InodeRef>() + name_len;
+    }
+    Ok(())
+}
+
+/// `print_inode_extref_item()`
+pub fn print_inode_extref_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let mut offset = 0;
+    while offset < data.len() {
+        let Ok((extref, rest)) = InodeExtref::ref_from_prefix(&data[offset..]) else {
+            break;
+        };
+        let name_len = extref.name_len.get() as usize;
+        let name = rest.get(..name_len).unwrap_or(&[]);
+        write!(
+            out,
+            "\t\tindex {} parent {} namelen {name_len} name: ",
+            extref.index.get(),
+            extref.parent_objectid.get()
+        )?;
+        print_escaped_name(out, name)?;
+        writeln!(out)?;
+        offset += size_of::<InodeExtref>() + name_len;
+    }
+    Ok(())
+}
+
+fn dir_item_type_str(ftype: u8) -> &'static str {
+    match ftype {
+        file_type::REG_FILE => "FILE",
+        file_type::DIR => "DIR",
+        file_type::CHRDEV => "CHRDEV",
+        file_type::BLKDEV => "BLKDEV",
+        file_type::FIFO => "FIFO",
+        file_type::SOCK => "SOCK",
+        file_type::SYMLINK => "SYMLINK",
+        file_type::XATTR => "XATTR",
+        _ => "UNKNOWN",
+    }
+}
+
+/// `print_dir_item()`
+pub fn print_dir_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let mut offset = 0;
+    while offset < data.len() {
+        let Ok((di, rest)) = DirItem::ref_from_prefix(&data[offset..]) else {
+            break;
+        };
+        let name_len = di.name_len.get() as usize;
+        let data_len = di.data_len.get() as usize;
+        let total_item = size_of::<DirItem>() + name_len + data_len;
+        if offset + total_item > data.len() {
+            break;
+        }
+
+        write!(out, "\t\tlocation ")?;
+        print_key(out, &di.location)?;
+        writeln!(out, " type {}", dir_item_type_str(di.r#type))?;
+
+        writeln!(
+            out,
+            "\t\ttransid {} data_len {data_len} name_len {name_len}",
+            di.transid.get()
+        )?;
+
+        let name = rest.get(..name_len).unwrap_or(&[]);
+        write!(out, "\t\tname: ")?;
+        print_escaped_name(out, name)?;
+        writeln!(out)?;
+
+        if data_len > 0 {
+            let item_data_slice = rest.get(name_len..name_len + data_len).unwrap_or(&[]);
+            write!(out, "\t\tdata ")?;
+            print_escaped_name(out, item_data_slice)?;
+            writeln!(out)?;
+        }
+
+        offset += total_item;
+    }
+    Ok(())
+}
+
+fn compress_type_str(c: u8) -> &'static str {
+    match c {
+        compress_type::NONE => "none",
+        compress_type::ZLIB => "zlib",
+        compress_type::LZO => "lzo",
+        compress_type::ZSTD => "zstd",
+        _ => "unknown",
+    }
+}
+
+/// `print_file_extent_item()`
+pub fn print_file_extent_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((fi, _)) = FileExtentItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tfile extent invalid");
+    };
+    let gen = fi.generation.get();
+    let extent_type = fi.r#type;
+    let type_str = match extent_type {
+        file_extent_type::INLINE => "inline",
+        file_extent_type::REG => "regular",
+        file_extent_type::PREALLOC => "prealloc",
+        _ => "unknown",
+    };
+    writeln!(out, "\t\tgeneration {gen} type {extent_type} ({type_str})")?;
+
+    let compress_str = compress_type_str(fi.compression);
+    if extent_type == file_extent_type::INLINE {
+        let inline_len = data.len().saturating_sub(21);
+        writeln!(
+            out,
+            "\t\tinline extent data size {inline_len} ram_bytes {} compression {} ({compress_str}) encryption {}",
+            fi.ram_bytes.get(),
+            fi.compression,
+            fi.encryption
+        )
+    } else if extent_type == file_extent_type::PREALLOC {
+        writeln!(
+            out,
+            "\t\tprealloc data disk byte {} nr {}",
+            fi.disk_bytenr.get(),
+            fi.disk_num_bytes.get()
+        )?;
+        writeln!(
+            out,
+            "\t\tprealloc data offset {} nr {}",
+            fi.offset.get(),
+            fi.num_bytes.get()
+        )
+    } else {
+        writeln!(
+            out,
+            "\t\textent data disk byte {} nr {}",
+            fi.disk_bytenr.get(),
+            fi.disk_num_bytes.get()
+        )?;
+        writeln!(
+            out,
+            "\t\textent data offset {} nr {} ram {}",
+            fi.offset.get(),
+            fi.num_bytes.get(),
+            fi.ram_bytes.get()
+        )?;
+        writeln!(
+            out,
+            "\t\textent compression {} ({compress_str})",
+            fi.compression
+        )?;
+        writeln!(out, "\t\textent encryption {}", fi.encryption)
+    }
+}
+
+/// `print_dir_log_item()`
+pub fn print_dir_log_item(out: &mut impl Write, data: &[u8]) -> io::Result<()> {
+    let Ok((dlog, _)) = DirLogItem::ref_from_prefix(data) else {
+        return writeln!(out, "\t\tdir log item invalid");
+    };
+    writeln!(out, "\t\tdir log end {}", dlog.end.get())
+}
+
 /// `btrfs_print_tree()` / `__btrfs_print_leaf()` for a leaf.
 pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<()> {
     let View::Leaf {
@@ -325,6 +602,16 @@ pub fn print_leaf(out: &mut impl Write, fs: &Fs, view: &View<'_>) -> io::Result<
         match KeyType(item.key.r#type) {
             KeyType::CHUNK_ITEM => print_chunk_item(out, item_payload)?,
             KeyType::DEV_ITEM => print_dev_item(out, item_payload)?,
+            KeyType::INODE_ITEM => print_inode_item(out, item_payload)?,
+            KeyType::INODE_REF => print_inode_ref_item(out, item_payload)?,
+            KeyType::INODE_EXTREF => print_inode_extref_item(out, item_payload)?,
+            KeyType::DIR_ITEM | KeyType::DIR_INDEX | KeyType::XATTR_ITEM => {
+                print_dir_item(out, item_payload)?;
+            }
+            KeyType::EXTENT_DATA => print_file_extent_item(out, item_payload)?,
+            KeyType::DIR_LOG_ITEM | KeyType::DIR_LOG_INDEX => {
+                print_dir_log_item(out, item_payload)?;
+            }
             _ => {}
         }
     }
@@ -974,4 +1261,46 @@ mod tests {
         assert!(output.contains("\titem 1 key (FIRST_CHUNK_TREE CHUNK_ITEM 1048576)"));
         assert!(output.contains("length 1048576 owner 2 stripe_len 65536 type SYSTEM"));
     }
+
+    #[test]
+    fn print_subvolume_tree_items() {
+        let mut out = Vec::new();
+
+        let mut inode = InodeItem::new_zeroed();
+        inode.generation = 1.into();
+        inode.size = 100.into();
+        inode.nbytes = 4096.into();
+        inode.nlink = 1.into();
+        inode.mode = 0o100644.into();
+        print_inode_item(&mut out, inode.as_bytes()).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("generation 1 transid 0 size 100 nbytes 4096"));
+        assert!(s.contains("mode 100644 links 1"));
+
+        let mut out = Vec::new();
+        let mut di = DirItem::new_zeroed();
+        di.location.objectid = 257.into();
+        di.location.r#type = KeyType::INODE_ITEM.0;
+        di.name_len = 4.into();
+        di.r#type = file_type::REG_FILE;
+        let mut di_bytes = di.as_bytes().to_vec();
+        di_bytes.extend_from_slice(b"test");
+        print_dir_item(&mut out, &di_bytes).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("location key (257 INODE_ITEM 0) type FILE"));
+        assert!(s.contains("name: test"));
+
+        let mut out = Vec::new();
+        let mut fe = FileExtentItem::new_zeroed();
+        fe.generation = 5.into();
+        fe.ram_bytes = 4096.into();
+        fe.r#type = file_extent_type::REG;
+        fe.disk_bytenr = (SZ_1M as u64).into();
+        fe.disk_num_bytes = 4096.into();
+        fe.num_bytes = 4096.into();
+        print_file_extent_item(&mut out, fe.as_bytes()).unwrap();
+        let s = String::from_utf8(out).unwrap();
+        assert!(s.contains("generation 5 type 1 (regular)"));
+        assert!(s.contains("extent data disk byte 1048576 nr 4096"));
+    }
 }
-- 
2.56.1

