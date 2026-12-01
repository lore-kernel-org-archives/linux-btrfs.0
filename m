Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111840;
	b=00499NlRKO8OWQtF5sK8hrnN3isbME9kuHdxm5xBgq2ItLn0fLDkrS4AndFnsFckgnxc
	 shz8Kv9QAW+AkGVV3nzEcsCDxmpInCzHa2lsm5NfmB1aEqhmUqGaxTtpNF/KQTe25ddgG
	 DFhKSajF2FmCqv7bxPfAw/LvtohRbeSS9RtFrShu1tC5Z1Ur9lWsH+6xpQBiRx1UlSQo5
	 RSoBjk6Jn57Y/idjN0+yt+Lpy/N3RGKeJuvOGLe0iajiGQWFMKqdroVzkDsTq2ZwLymJb
	 x7mlmlE6jw5nZfzsB0E+t4lRIoVGgmBmQ2H57Rtm6OcxO2S1r969STg4Qr1YYNQguNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111840;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=phQgpWbTdQLTD3eMNmZKC+Jk1fgT7eAa33rP2SRfE5o=;
	b=sxWCuMrXX4IMPWoCUsAHVVthFC0Qp2/Lj9pYRXDo7GyzGalE0S6OSl2u9l2p8VNOFUTE
	 Q6ANgR5Els/KxIl87yqIGwRWAVvmifZtfVN42SNAE+UTgJPvp1b/KWeQefjN2RWG6ou9h
	 a5Dk8xqD350vQQ/GhzSY76YWtCY50nSi1b5GmFaOfWDAMU7iti4ZDr6k0qb7P5BCQbKxj
	 12l7F//jxPlYQKKB0TKFbuGhKWBLWHA7txri8MLbKcMpPwYqbL2E2lvRdWZ4JSDr5YbMQ
	 FlnBx8NMs6zd53s6Cbd7pDGDTpEKo4Dyc19H9DvPlIkY1fxF6t3sgmegYUyMhnst42Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=JASfBkej;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=JASfBkej;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C87606A32E
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C87606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=JASfBkej;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=JASfBkej
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5D4121F7C2
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111836; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=phQgpWbTdQLTD3eMNmZKC+Jk1fgT7eAa33rP2SRfE5o=;
	b=JASfBkejOKoktqGkFyRRVthjrAtXWaGrTPwr9MTzotQ4vJEgoqCuvwywj8+Q4HOsdzwA5L
	9LtBgkSDTXGeM4KyU2PGXP4xQGH5l024UASBqbxfnzfCCeUwh1W5qE7MU/pbrIPXyhqviV
	1F9IR4qs8ZZfciAJjz+LWV+BoR7mkN4=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=JASfBkej
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796111836; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=phQgpWbTdQLTD3eMNmZKC+Jk1fgT7eAa33rP2SRfE5o=;
	b=JASfBkejOKoktqGkFyRRVthjrAtXWaGrTPwr9MTzotQ4vJEgoqCuvwywj8+Q4HOsdzwA5L
	9LtBgkSDTXGeM4KyU2PGXP4xQGH5l024UASBqbxfnzfCCeUwh1W5qE7MU/pbrIPXyhqviV
	1F9IR4qs8ZZfciAJjz+LWV+BoR7mkN4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E38C2134E9
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 07:57:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WbkGJ9h9DmsnMgAAD6G6ig:T2
	(envelope-from <wqu@suse.com>)
	for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 07:57:14 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 01/15] btrfs-progs: rust: introduce on-disk format definitions
Date: Tue,  1 Dec 2026 18:26:36 +1030
Message-ID: <b933bce679ef3acbdf71e23c2efb9e75bb992cda.1796111695.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 5D4121F7C2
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
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email]
X-Spam-Score: -12.01

Start the experimental Rust part in a new top-level rust/ directory, as
a standalone Cargo package. The existing C build does not refer to it.

The disk module defines the on-disk formats of btrfs_tree.h as
They live in btrfs_tree.rs in header order, with the C field names.
Each struct has a compile-time size check, like the ioctl structures.

Constants are in consts.rs, key types are associated consts of the
KeyType newtype so that unknown values are preserved. It includes the
key types that are only defined in ctree.h.

The two unions in btrfs_disk_balance_args are plain Le64 fields with
safe min/max accessors, which avoids unsafe reads.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 rust/.gitignore             |   1 +
 rust/Cargo.lock             |  65 +++
 rust/Cargo.toml             |  10 +
 rust/README.md              |  21 +
 rust/src/disk/btrfs_tree.rs | 816 ++++++++++++++++++++++++++++++++++++
 rust/src/disk/consts.rs     | 526 +++++++++++++++++++++++
 rust/src/disk/mod.rs        |  20 +
 rust/src/lib.rs             |   6 +
 rust/src/sizes.rs           |  14 +
 rust/tests/parse.rs         |  82 ++++
 10 files changed, 1561 insertions(+)
 create mode 100644 rust/.gitignore
 create mode 100644 rust/Cargo.lock
 create mode 100644 rust/Cargo.toml
 create mode 100644 rust/README.md
 create mode 100644 rust/src/disk/btrfs_tree.rs
 create mode 100644 rust/src/disk/consts.rs
 create mode 100644 rust/src/disk/mod.rs
 create mode 100644 rust/src/lib.rs
 create mode 100644 rust/src/sizes.rs
 create mode 100644 rust/tests/parse.rs

diff --git a/rust/.gitignore b/rust/.gitignore
new file mode 100644
index 000000000000..b83d22266ac8
--- /dev/null
+++ b/rust/.gitignore
@@ -0,0 +1 @@
+/target/
diff --git a/rust/Cargo.lock b/rust/Cargo.lock
new file mode 100644
index 000000000000..293784f98fda
--- /dev/null
+++ b/rust/Cargo.lock
@@ -0,0 +1,65 @@
+# This file is automatically @generated by Cargo.
+# It is not intended for manual editing.
+version = 4
+
+[[package]]
+name = "btrfs-rs"
+version = "0.0.0"
+dependencies = [
+ "zerocopy",
+]
+
+[[package]]
+name = "proc-macro2"
+version = "1.0.107"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "985e7ec9bb745e6ce6535b544d84d6cd6f7ad8bd711c398938ae983b91a766d9"
+dependencies = [
+ "unicode-ident",
+]
+
+[[package]]
+name = "quote"
+version = "1.0.47"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "1fbf4db142a473a8d80c26bbf18454ed458bf8d26c8219c331daecfdbd079001"
+dependencies = [
+ "proc-macro2",
+]
+
+[[package]]
+name = "syn"
+version = "2.0.119"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "872831b642d1a07999a962a351ed35b955ea2cfc8f3862091e2a240a84f17297"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "unicode-ident",
+]
+
+[[package]]
+name = "unicode-ident"
+version = "1.0.27"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "a2c754d6c33795a1c324727428e5a7dedb5b06195f9890bdbcba760d3e246563"
+
+[[package]]
+name = "zerocopy"
+version = "0.8.66"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "cba8a86aee14fc8cc6c208af60854b3d4ab7185a9a369a12c648faa2716ff42a"
+dependencies = [
+ "zerocopy-derive",
+]
+
+[[package]]
+name = "zerocopy-derive"
+version = "0.8.66"
+source = "registry+https://github.com/rust-lang/crates.io-index"
+checksum = "f89bca3b96ceb3cfcb4572790402f977442270d252b9a8504ebc258760c55f94"
+dependencies = [
+ "proc-macro2",
+ "quote",
+ "syn",
+]
diff --git a/rust/Cargo.toml b/rust/Cargo.toml
new file mode 100644
index 000000000000..bc832e7218f8
--- /dev/null
+++ b/rust/Cargo.toml
@@ -0,0 +1,10 @@
+[package]
+name = "btrfs-rs"
+description = "Experimental Rust implementation of btrfs-progs"
+version = "0.0.0"
+edition = "2021"
+license = "GPL-2.0-only"
+publish = false
+
+[dependencies]
+zerocopy = { version = "0.8", features = ["derive"] }
diff --git a/rust/README.md b/rust/README.md
new file mode 100644
index 000000000000..b2b3c9446ac2
--- /dev/null
+++ b/rust/README.md
@@ -0,0 +1,21 @@
+# btrfs-rs (experimental)
+
+Experimental Rust implementation of btrfs-progs.
+
+The long term goal is a function-parity Rust version of btrfs-progs, not just
+read-only tools. The near term goal is to evaluate the approach with
+`inspect-internal dump-super` and `inspect-internal dump-tree`.
+
+For evaluation only. Not part of the default build and not installed.
+
+## Layout
+
+- `src/disk/`: on-disk format definitions (no I/O).
+
+## Building
+
+```
+cd rust
+cargo build
+cargo test
+```
diff --git a/rust/src/disk/btrfs_tree.rs b/rust/src/disk/btrfs_tree.rs
new file mode 100644
index 000000000000..66f755348850
--- /dev/null
+++ b/rust/src/disk/btrfs_tree.rs
@@ -0,0 +1,816 @@
+//! On-disk structures of `kernel-shared/uapi/btrfs_tree.h`, in header order.
+
+use crate::disk::consts::limits;
+use crate::disk::{Le16, Le32, Le64};
+use crate::sizes::*;
+use zerocopy::{FromBytes, Immutable, IntoBytes, KnownLayout, Unaligned};
+
+/// `btrfs_disk_key`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DiskKey {
+    pub objectid: Le64,
+    pub r#type: u8,
+    pub offset: Le64,
+}
+const _: () = assert!(size_of::<DiskKey>() == 17);
+
+/// `btrfs_header`, at the start of every tree block.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct Header {
+    pub csum: [u8; limits::CSUM_SIZE],
+    pub fsid: [u8; limits::FSID_SIZE],
+    pub bytenr: Le64,
+    pub flags: Le64,
+    pub chunk_tree_uuid: [u8; limits::UUID_SIZE],
+    pub generation: Le64,
+    pub owner: Le64,
+    pub nritems: Le32,
+    pub level: u8,
+}
+const _: () = assert!(size_of::<Header>() == 101);
+
+/// `btrfs_root_backup`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct RootBackup {
+    pub tree_root: Le64,
+    pub tree_root_gen: Le64,
+    pub chunk_root: Le64,
+    pub chunk_root_gen: Le64,
+    pub extent_root: Le64,
+    pub extent_root_gen: Le64,
+    pub fs_root: Le64,
+    pub fs_root_gen: Le64,
+    pub dev_root: Le64,
+    pub dev_root_gen: Le64,
+    pub csum_root: Le64,
+    pub csum_root_gen: Le64,
+    pub total_bytes: Le64,
+    pub bytes_used: Le64,
+    pub num_devices: Le64,
+    pub unused_64: [Le64; 4],
+    pub tree_root_level: u8,
+    pub chunk_root_level: u8,
+    pub extent_root_level: u8,
+    pub fs_root_level: u8,
+    pub dev_root_level: u8,
+    pub csum_root_level: u8,
+    pub unused_8: [u8; 10],
+}
+const _: () = assert!(size_of::<RootBackup>() == 168);
+
+/// `btrfs_item`, a leaf entry. `offset` is relative to the end of the
+/// header.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct Item {
+    pub key: DiskKey,
+    pub offset: Le32,
+    pub size: Le32,
+}
+const _: () = assert!(size_of::<Item>() == 25);
+
+/// `btrfs_key_ptr`, a node entry.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct KeyPtr {
+    pub key: DiskKey,
+    pub blockptr: Le64,
+    pub generation: Le64,
+}
+const _: () = assert!(size_of::<KeyPtr>() == 33);
+
+/// `btrfs_dev_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DevItem {
+    pub devid: Le64,
+    pub total_bytes: Le64,
+    pub bytes_used: Le64,
+    pub io_align: Le32,
+    pub io_width: Le32,
+    pub sector_size: Le32,
+    pub r#type: Le64,
+    pub generation: Le64,
+    pub start_offset: Le64,
+    pub dev_group: Le32,
+    pub seek_speed: u8,
+    pub bandwidth: u8,
+    pub uuid: [u8; limits::UUID_SIZE],
+    pub fsid: [u8; limits::UUID_SIZE],
+}
+const _: () = assert!(size_of::<DevItem>() == 98);
+
+/// `btrfs_stripe`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct Stripe {
+    pub devid: Le64,
+    pub offset: Le64,
+    pub dev_uuid: [u8; limits::UUID_SIZE],
+}
+const _: () = assert!(size_of::<Stripe>() == 32);
+
+/// `btrfs_chunk` item header. `num_stripes` [`Stripe`]s follow in the item payload.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct Chunk {
+    pub length: Le64,
+    pub owner: Le64,
+    pub stripe_len: Le64,
+    pub r#type: Le64,
+    pub io_align: Le32,
+    pub io_width: Le32,
+    pub sector_size: Le32,
+    pub num_stripes: Le16,
+    pub sub_stripes: Le16,
+}
+const _: () = assert!(size_of::<Chunk>() == 48);
+
+/// `btrfs_super_block`, 4096 bytes.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct SuperBlock {
+    pub csum: [u8; limits::CSUM_SIZE],
+    pub fsid: [u8; limits::FSID_SIZE],
+    pub bytenr: Le64,
+    pub flags: Le64,
+    pub magic: Le64,
+    pub generation: Le64,
+    pub root: Le64,
+    pub chunk_root: Le64,
+    pub log_root: Le64,
+    pub __unused_log_root_transid: Le64,
+    pub total_bytes: Le64,
+    pub bytes_used: Le64,
+    pub root_dir_objectid: Le64,
+    pub num_devices: Le64,
+    pub sectorsize: Le32,
+    pub nodesize: Le32,
+    pub __unused_leafsize: Le32,
+    pub stripesize: Le32,
+    pub sys_chunk_array_size: Le32,
+    pub chunk_root_generation: Le64,
+    pub compat_flags: Le64,
+    pub compat_ro_flags: Le64,
+    pub incompat_flags: Le64,
+    pub csum_type: Le16,
+    pub root_level: u8,
+    pub chunk_root_level: u8,
+    pub log_root_level: u8,
+    pub dev_item: DevItem,
+    pub label: [u8; limits::LABEL_SIZE],
+    pub cache_generation: Le64,
+    pub uuid_tree_generation: Le64,
+    pub metadata_uuid: [u8; limits::FSID_SIZE],
+    pub nr_global_roots: Le64,
+    pub remap_root: Le64,
+    pub remap_root_generation: Le64,
+    pub remap_root_level: u8,
+    pub reserved: [u8; 199],
+    pub sys_chunk_array: [u8; limits::SYSTEM_CHUNK_ARRAY_SIZE],
+    pub super_roots: [RootBackup; limits::NUM_BACKUP_ROOTS],
+    pub padding: [u8; 565],
+}
+const _: () = assert!(size_of::<SuperBlock>() == SZ_4K);
+
+/// `btrfs_free_space_entry`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct FreeSpaceEntry {
+    pub offset: Le64,
+    pub bytes: Le64,
+    pub r#type: u8,
+}
+const _: () = assert!(size_of::<FreeSpaceEntry>() == 17);
+
+/// `btrfs_free_space_header`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct FreeSpaceHeader {
+    pub location: DiskKey,
+    pub generation: Le64,
+    pub num_entries: Le64,
+    pub num_bitmaps: Le64,
+}
+const _: () = assert!(size_of::<FreeSpaceHeader>() == 41);
+
+/// `btrfs_raid_stride`, the element of a `btrfs_stripe_extent`.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct RaidStride {
+    pub devid: Le64,
+    pub physical: Le64,
+}
+const _: () = assert!(size_of::<RaidStride>() == 16);
+
+/// `btrfs_extent_item`, inline refs follow.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct ExtentItem {
+    pub refs: Le64,
+    pub generation: Le64,
+    pub flags: Le64,
+}
+const _: () = assert!(size_of::<ExtentItem>() == 24);
+
+/// `btrfs_extent_item_v0`, obsolete.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct ExtentItemV0 {
+    pub refs: Le32,
+}
+const _: () = assert!(size_of::<ExtentItemV0>() == 4);
+
+/// `btrfs_tree_block_info`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct TreeBlockInfo {
+    pub key: DiskKey,
+    pub level: u8,
+}
+const _: () = assert!(size_of::<TreeBlockInfo>() == 18);
+
+/// `btrfs_extent_data_ref`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct ExtentDataRef {
+    pub root: Le64,
+    pub objectid: Le64,
+    pub offset: Le64,
+    pub count: Le32,
+}
+const _: () = assert!(size_of::<ExtentDataRef>() == 28);
+
+/// `btrfs_shared_data_ref`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct SharedDataRef {
+    pub count: Le32,
+}
+const _: () = assert!(size_of::<SharedDataRef>() == 4);
+
+/// `btrfs_extent_owner_ref`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct ExtentOwnerRef {
+    pub root_id: Le64,
+}
+const _: () = assert!(size_of::<ExtentOwnerRef>() == 8);
+
+/// `btrfs_extent_inline_ref`. For `EXTENT_DATA_REF` the offset field is
+/// the start of a [`ExtentDataRef`] instead.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct ExtentInlineRef {
+    pub r#type: u8,
+    pub offset: Le64,
+}
+const _: () = assert!(size_of::<ExtentInlineRef>() == 9);
+
+/// `btrfs_dev_extent`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DevExtent {
+    pub chunk_tree: Le64,
+    pub chunk_objectid: Le64,
+    pub chunk_offset: Le64,
+    pub length: Le64,
+    pub chunk_tree_uuid: [u8; limits::UUID_SIZE],
+}
+const _: () = assert!(size_of::<DevExtent>() == 48);
+
+/// `btrfs_inode_ref`, `name_len` bytes of name follow.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct InodeRef {
+    pub index: Le64,
+    pub name_len: Le16,
+}
+const _: () = assert!(size_of::<InodeRef>() == 10);
+
+/// `btrfs_inode_extref`, `name_len` bytes of name follow.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct InodeExtref {
+    pub parent_objectid: Le64,
+    pub index: Le64,
+    pub name_len: Le16,
+}
+const _: () = assert!(size_of::<InodeExtref>() == 18);
+
+/// `btrfs_timespec`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct Timespec {
+    pub sec: Le64,
+    pub nsec: Le32,
+}
+const _: () = assert!(size_of::<Timespec>() == 12);
+
+/// `btrfs_inode_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct InodeItem {
+    pub generation: Le64,
+    pub transid: Le64,
+    pub size: Le64,
+    pub nbytes: Le64,
+    pub block_group: Le64,
+    pub nlink: Le32,
+    pub uid: Le32,
+    pub gid: Le32,
+    pub mode: Le32,
+    pub rdev: Le64,
+    pub flags: Le64,
+    pub sequence: Le64,
+    pub reserved: [Le64; 4],
+    pub atime: Timespec,
+    pub ctime: Timespec,
+    pub mtime: Timespec,
+    pub otime: Timespec,
+}
+const _: () = assert!(size_of::<InodeItem>() == 160);
+
+/// `btrfs_dir_log_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DirLogItem {
+    pub end: Le64,
+}
+const _: () = assert!(size_of::<DirLogItem>() == 8);
+
+/// `btrfs_dir_item`, `name_len` bytes of name and `data_len` bytes of data
+/// follow.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DirItem {
+    pub location: DiskKey,
+    pub transid: Le64,
+    pub data_len: Le16,
+    pub name_len: Le16,
+    pub r#type: u8,
+}
+const _: () = assert!(size_of::<DirItem>() == 30);
+
+/// `btrfs_root_item`. Items written before `generation_v2` was introduced
+/// end right before that field.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct RootItem {
+    pub inode: InodeItem,
+    pub generation: Le64,
+    pub root_dirid: Le64,
+    pub bytenr: Le64,
+    pub byte_limit: Le64,
+    pub bytes_used: Le64,
+    pub last_snapshot: Le64,
+    pub flags: Le64,
+    pub refs: Le32,
+    pub drop_progress: DiskKey,
+    pub drop_level: u8,
+    pub level: u8,
+    pub generation_v2: Le64,
+    pub uuid: [u8; limits::UUID_SIZE],
+    pub parent_uuid: [u8; limits::UUID_SIZE],
+    pub received_uuid: [u8; limits::UUID_SIZE],
+    pub ctransid: Le64,
+    pub otransid: Le64,
+    pub stransid: Le64,
+    pub rtransid: Le64,
+    pub ctime: Timespec,
+    pub otime: Timespec,
+    pub stime: Timespec,
+    pub rtime: Timespec,
+    pub reserved: [Le64; 8],
+}
+const _: () = assert!(size_of::<RootItem>() == 439);
+
+/// `btrfs_root_ref`, `name_len` bytes of name follow.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct RootRef {
+    pub dirid: Le64,
+    pub sequence: Le64,
+    pub name_len: Le16,
+}
+const _: () = assert!(size_of::<RootRef>() == 18);
+
+/// `btrfs_disk_balance_args`. `usage` and `limit` are unions in C: the
+/// same 8 bytes are also `usage_min`/`usage_max` and
+/// `limit_min`/`limit_max`, see the accessors.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DiskBalanceArgs {
+    pub profiles: Le64,
+    pub usage: Le64,
+    pub devid: Le64,
+    pub pstart: Le64,
+    pub pend: Le64,
+    pub vstart: Le64,
+    pub vend: Le64,
+    pub target: Le64,
+    pub flags: Le64,
+    pub limit: Le64,
+    pub stripes_min: Le32,
+    pub stripes_max: Le32,
+    pub unused: [Le64; 6],
+}
+const _: () = assert!(size_of::<DiskBalanceArgs>() == 136);
+
+/// `btrfs_balance_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct BalanceItem {
+    pub flags: Le64,
+    pub data: DiskBalanceArgs,
+    pub meta: DiskBalanceArgs,
+    pub sys: DiskBalanceArgs,
+    pub unused: [Le64; 4],
+}
+const _: () = assert!(size_of::<BalanceItem>() == 448);
+
+/// `btrfs_file_extent_item`. For inline extents the data starts at
+/// `disk_bytenr`.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct FileExtentItem {
+    pub generation: Le64,
+    pub ram_bytes: Le64,
+    pub compression: u8,
+    pub encryption: u8,
+    pub other_encoding: Le16,
+    pub r#type: u8,
+    pub disk_bytenr: Le64,
+    pub disk_num_bytes: Le64,
+    pub offset: Le64,
+    pub num_bytes: Le64,
+}
+const _: () = assert!(size_of::<FileExtentItem>() == 53);
+
+/// `btrfs_csum_item`, the first byte of a checksum array.
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct CsumItem {
+    pub csum: u8,
+}
+const _: () = assert!(size_of::<CsumItem>() == 1);
+
+/// `btrfs_dev_stats_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DevStatsItem {
+    pub values: [Le64; limits::DEV_STAT_VALUES_MAX],
+}
+const _: () = assert!(size_of::<DevStatsItem>() == 40);
+
+/// `btrfs_dev_replace_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct DevReplaceItem {
+    pub src_devid: Le64,
+    pub cursor_left: Le64,
+    pub cursor_right: Le64,
+    pub cont_reading_from_srcdev_mode: Le64,
+    pub replace_state: Le64,
+    pub time_started: Le64,
+    pub time_stopped: Le64,
+    pub num_write_errors: Le64,
+    pub num_uncorrectable_read_errors: Le64,
+}
+const _: () = assert!(size_of::<DevReplaceItem>() == 72);
+
+/// `btrfs_block_group_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct BlockGroupItem {
+    pub used: Le64,
+    pub chunk_objectid: Le64,
+    pub flags: Le64,
+}
+const _: () = assert!(size_of::<BlockGroupItem>() == 24);
+
+/// `btrfs_block_group_item_v2`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct BlockGroupItemV2 {
+    pub used: Le64,
+    pub chunk_objectid: Le64,
+    pub flags: Le64,
+    pub remap_bytes: Le64,
+    pub identity_remap_count: Le32,
+}
+const _: () = assert!(size_of::<BlockGroupItemV2>() == 36);
+
+/// `btrfs_free_space_info`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct FreeSpaceInfo {
+    pub extent_count: Le32,
+    pub flags: Le32,
+}
+const _: () = assert!(size_of::<FreeSpaceInfo>() == 8);
+
+/// `btrfs_qgroup_status_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct QgroupStatusItem {
+    pub version: Le64,
+    pub generation: Le64,
+    pub flags: Le64,
+    pub rescan: Le64,
+    pub enable_gen: Le64,
+}
+const _: () = assert!(size_of::<QgroupStatusItem>() == 40);
+
+/// `btrfs_qgroup_info_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct QgroupInfoItem {
+    pub generation: Le64,
+    pub rfer: Le64,
+    pub rfer_cmpr: Le64,
+    pub excl: Le64,
+    pub excl_cmpr: Le64,
+}
+const _: () = assert!(size_of::<QgroupInfoItem>() == 40);
+
+/// `btrfs_qgroup_limit_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct QgroupLimitItem {
+    pub flags: Le64,
+    pub max_rfer: Le64,
+    pub max_excl: Le64,
+    pub rsv_rfer: Le64,
+    pub rsv_excl: Le64,
+}
+const _: () = assert!(size_of::<QgroupLimitItem>() == 40);
+
+/// `btrfs_verity_descriptor_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct VerityDescriptorItem {
+    pub size: Le64,
+    pub reserved: [Le64; 2],
+    pub encryption: u8,
+}
+const _: () = assert!(size_of::<VerityDescriptorItem>() == 25);
+
+/// `btrfs_remap_item`
+#[derive(
+    Debug, Clone, Copy, PartialEq, FromBytes, IntoBytes, KnownLayout, Immutable, Unaligned,
+)]
+#[repr(C)]
+pub struct RemapItem {
+    pub address: Le64,
+}
+const _: () = assert!(size_of::<RemapItem>() == 8);
+
+impl DiskBalanceArgs {
+    pub fn usage_min(&self) -> u32 {
+        self.usage.get() as u32
+    }
+
+    pub fn usage_max(&self) -> u32 {
+        (self.usage.get() >> 32) as u32
+    }
+
+    pub fn limit_min(&self) -> u32 {
+        self.limit.get() as u32
+    }
+
+    pub fn limit_max(&self) -> u32 {
+        (self.limit.get() >> 32) as u32
+    }
+}
+
+/// The item type of a key. A newtype rather than an enum so that unknown
+/// values are preserved.
+#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Debug)]
+pub struct KeyType(pub u8);
+
+/// CPU-side key (`btrfs_key`). Fields are in tree order, so the derived `Ord`
+/// is the key comparison.
+#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash, Debug)]
+pub struct Key {
+    pub objectid: u64,
+    pub r#type: KeyType,
+    pub offset: u64,
+}
+
+impl From<&DiskKey> for Key {
+    fn from(k: &DiskKey) -> Key {
+        Key {
+            objectid: k.objectid.get(),
+            r#type: KeyType(k.r#type),
+            offset: k.offset.get(),
+        }
+    }
+}
+
+impl From<&Key> for DiskKey {
+    fn from(k: &Key) -> DiskKey {
+        DiskKey {
+            objectid: k.objectid.into(),
+            r#type: k.r#type.0,
+            offset: k.offset.into(),
+        }
+    }
+}
+
+/// Size of a root item without the fields from `generation_v2` on
+/// (`btrfs_legacy_root_item_size()`).
+pub const LEGACY_ROOT_ITEM_SIZE: usize = core::mem::offset_of!(RootItem, generation_v2);
+
+/// The level of a qgroup id (`btrfs_qgroup_level()`).
+pub const fn qgroup_level(qgroupid: u64) -> u16 {
+    (qgroupid >> crate::disk::consts::qgroup::LEVEL_SHIFT) as u16
+}
+
+impl KeyType {
+    /// `BTRFS_INODE_ITEM_KEY`
+    pub const INODE_ITEM: KeyType = KeyType(1);
+    /// `BTRFS_INODE_REF_KEY`
+    pub const INODE_REF: KeyType = KeyType(12);
+    /// `BTRFS_INODE_EXTREF_KEY`
+    pub const INODE_EXTREF: KeyType = KeyType(13);
+    /// `BTRFS_XATTR_ITEM_KEY`
+    pub const XATTR_ITEM: KeyType = KeyType(24);
+    /// `BTRFS_VERITY_DESC_ITEM_KEY`
+    pub const VERITY_DESC_ITEM: KeyType = KeyType(36);
+    /// `BTRFS_VERITY_MERKLE_ITEM_KEY`
+    pub const VERITY_MERKLE_ITEM: KeyType = KeyType(37);
+    /// `BTRFS_FSCRYPT_INODE_CTX_KEY`
+    pub const FSCRYPT_INODE_CTX: KeyType = KeyType(41);
+    /// `BTRFS_FSCRYPT_CTX_KEY`
+    pub const FSCRYPT_CTX: KeyType = KeyType(42);
+    /// `BTRFS_ORPHAN_ITEM_KEY`
+    pub const ORPHAN_ITEM: KeyType = KeyType(48);
+    /// `BTRFS_DIR_LOG_ITEM_KEY`
+    pub const DIR_LOG_ITEM: KeyType = KeyType(60);
+    /// `BTRFS_DIR_LOG_INDEX_KEY`
+    pub const DIR_LOG_INDEX: KeyType = KeyType(72);
+    /// `BTRFS_DIR_ITEM_KEY`
+    pub const DIR_ITEM: KeyType = KeyType(84);
+    /// `BTRFS_DIR_INDEX_KEY`
+    pub const DIR_INDEX: KeyType = KeyType(96);
+    /// `BTRFS_EXTENT_DATA_KEY`
+    pub const EXTENT_DATA: KeyType = KeyType(108);
+    /// `BTRFS_CSUM_ITEM_KEY`, defined in `kernel-shared/ctree.h`
+    pub const CSUM_ITEM: KeyType = KeyType(120);
+    /// `BTRFS_EXTENT_CSUM_KEY`
+    pub const EXTENT_CSUM: KeyType = KeyType(128);
+    /// `BTRFS_ROOT_ITEM_KEY`
+    pub const ROOT_ITEM: KeyType = KeyType(132);
+    /// `BTRFS_ROOT_BACKREF_KEY`
+    pub const ROOT_BACKREF: KeyType = KeyType(144);
+    /// `BTRFS_ROOT_REF_KEY`
+    pub const ROOT_REF: KeyType = KeyType(156);
+    /// `BTRFS_EXTENT_ITEM_KEY`
+    pub const EXTENT_ITEM: KeyType = KeyType(168);
+    /// `BTRFS_METADATA_ITEM_KEY`
+    pub const METADATA_ITEM: KeyType = KeyType(169);
+    /// `BTRFS_EXTENT_OWNER_REF_KEY`
+    pub const EXTENT_OWNER_REF: KeyType = KeyType(172);
+    /// `BTRFS_TREE_BLOCK_REF_KEY`
+    pub const TREE_BLOCK_REF: KeyType = KeyType(176);
+    /// `BTRFS_EXTENT_DATA_REF_KEY`
+    pub const EXTENT_DATA_REF: KeyType = KeyType(178);
+    /// `BTRFS_EXTENT_REF_V0_KEY`, defined in `kernel-shared/ctree.h`
+    pub const EXTENT_REF_V0: KeyType = KeyType(180);
+    /// `BTRFS_SHARED_BLOCK_REF_KEY`
+    pub const SHARED_BLOCK_REF: KeyType = KeyType(182);
+    /// `BTRFS_SHARED_DATA_REF_KEY`
+    pub const SHARED_DATA_REF: KeyType = KeyType(184);
+    /// `BTRFS_BLOCK_GROUP_ITEM_KEY`
+    pub const BLOCK_GROUP_ITEM: KeyType = KeyType(192);
+    /// `BTRFS_FREE_SPACE_INFO_KEY`
+    pub const FREE_SPACE_INFO: KeyType = KeyType(198);
+    /// `BTRFS_FREE_SPACE_EXTENT_KEY`
+    pub const FREE_SPACE_EXTENT: KeyType = KeyType(199);
+    /// `BTRFS_FREE_SPACE_BITMAP_KEY`
+    pub const FREE_SPACE_BITMAP: KeyType = KeyType(200);
+    /// `BTRFS_DEV_EXTENT_KEY`
+    pub const DEV_EXTENT: KeyType = KeyType(204);
+    /// `BTRFS_DEV_ITEM_KEY`
+    pub const DEV_ITEM: KeyType = KeyType(216);
+    /// `BTRFS_CHUNK_ITEM_KEY`
+    pub const CHUNK_ITEM: KeyType = KeyType(228);
+    /// `BTRFS_RAID_STRIPE_KEY`
+    pub const RAID_STRIPE: KeyType = KeyType(230);
+    /// `BTRFS_IDENTITY_REMAP_KEY`, defined in `kernel-shared/ctree.h`
+    pub const IDENTITY_REMAP: KeyType = KeyType(234);
+    /// `BTRFS_REMAP_KEY`, defined in `kernel-shared/ctree.h`
+    pub const REMAP: KeyType = KeyType(235);
+    /// `BTRFS_REMAP_BACKREF_KEY`, defined in `kernel-shared/ctree.h`
+    pub const REMAP_BACKREF: KeyType = KeyType(236);
+    /// `BTRFS_QGROUP_STATUS_KEY`
+    pub const QGROUP_STATUS: KeyType = KeyType(240);
+    /// `BTRFS_QGROUP_INFO_KEY`
+    pub const QGROUP_INFO: KeyType = KeyType(242);
+    /// `BTRFS_QGROUP_LIMIT_KEY`
+    pub const QGROUP_LIMIT: KeyType = KeyType(244);
+    /// `BTRFS_QGROUP_RELATION_KEY`
+    pub const QGROUP_RELATION: KeyType = KeyType(246);
+    /// `BTRFS_BALANCE_ITEM_KEY`
+    pub const BALANCE_ITEM: KeyType = KeyType(248);
+    /// `BTRFS_TEMPORARY_ITEM_KEY`
+    pub const TEMPORARY_ITEM: KeyType = KeyType(248);
+    /// `BTRFS_DEV_STATS_KEY`
+    pub const DEV_STATS: KeyType = KeyType(249);
+    /// `BTRFS_PERSISTENT_ITEM_KEY`
+    pub const PERSISTENT_ITEM: KeyType = KeyType(249);
+    /// `BTRFS_DEV_REPLACE_KEY`
+    pub const DEV_REPLACE: KeyType = KeyType(250);
+    /// `BTRFS_UUID_KEY_SUBVOL`
+    pub const UUID_KEY_SUBVOL: KeyType = KeyType(251);
+    /// `BTRFS_UUID_KEY_RECEIVED_SUBVOL`
+    pub const UUID_KEY_RECEIVED_SUBVOL: KeyType = KeyType(252);
+    /// `BTRFS_STRING_ITEM_KEY`
+    pub const STRING_ITEM: KeyType = KeyType(253);
+}
diff --git a/rust/src/disk/consts.rs b/rust/src/disk/consts.rs
new file mode 100644
index 000000000000..981308582389
--- /dev/null
+++ b/rust/src/disk/consts.rs
@@ -0,0 +1,526 @@
+//! Constants from `kernel-shared/uapi/btrfs_tree.h` and `btrfs.h`.
+//!
+//! One module per group, named after the C prefix without `BTRFS_` and the
+//! group suffix, e.g. `BTRFS_ROOT_TREE_OBJECTID` is `objectid::ROOT_TREE`.
+//! Key types are associated consts of [`crate::disk::KeyType`]. Each constant is
+//! documented with the C macro it mirrors.
+
+use crate::sizes::*;
+
+pub mod limits {
+    use crate::sizes::*;
+    /// `BTRFS_MAX_LEVEL`
+    pub const MAX_LEVEL: usize = 8;
+    /// `BTRFS_NAME_LEN`
+    pub const NAME_LEN: usize = 255;
+    /// `BTRFS_LINK_MAX`
+    pub const LINK_MAX: usize = SZ_64K;
+    /// `BTRFS_CSUM_SIZE`
+    pub const CSUM_SIZE: usize = 32;
+    /// `BTRFS_FSID_SIZE`
+    pub const FSID_SIZE: usize = 16;
+    /// `BTRFS_UUID_SIZE`
+    pub const UUID_SIZE: usize = 16;
+    /// `BTRFS_LABEL_SIZE`
+    pub const LABEL_SIZE: usize = 256;
+    /// `BTRFS_SYSTEM_CHUNK_ARRAY_SIZE`
+    pub const SYSTEM_CHUNK_ARRAY_SIZE: usize = SZ_2K;
+    /// `BTRFS_NUM_BACKUP_ROOTS`
+    pub const NUM_BACKUP_ROOTS: usize = 4;
+    /// `BTRFS_DEV_STAT_VALUES_MAX`
+    pub const DEV_STAT_VALUES_MAX: usize = 5;
+    /// `BTRFS_MAX_METADATA_BLOCKSIZE`
+    /// No NODESIZE_MIN, as it will be sectorsize.
+    pub const NODESIZE_MAX: usize = SZ_64K;
+    /// Proper limits on sectorsize.
+    pub const SECTORSIZE_MIN: usize = SZ_4K;
+    pub const SECTORSIZE_MAX: usize = SZ_64K;
+}
+
+pub mod magic {
+    /// `BTRFS_MAGIC`
+    pub const BTRFS: u64 = 0x4D5F_5366_5248_425F;
+}
+
+pub mod objectid {
+    /// `BTRFS_ROOT_TREE_OBJECTID`
+    pub const ROOT_TREE: u64 = 1;
+    /// `BTRFS_EXTENT_TREE_OBJECTID`
+    pub const EXTENT_TREE: u64 = 2;
+    /// `BTRFS_CHUNK_TREE_OBJECTID`
+    pub const CHUNK_TREE: u64 = 3;
+    /// `BTRFS_DEV_TREE_OBJECTID`
+    pub const DEV_TREE: u64 = 4;
+    /// `BTRFS_FS_TREE_OBJECTID`
+    pub const FS_TREE: u64 = 5;
+    /// `BTRFS_ROOT_TREE_DIR_OBJECTID`
+    pub const ROOT_TREE_DIR: u64 = 6;
+    /// `BTRFS_CSUM_TREE_OBJECTID`
+    pub const CSUM_TREE: u64 = 7;
+    /// `BTRFS_QUOTA_TREE_OBJECTID`
+    pub const QUOTA_TREE: u64 = 8;
+    /// `BTRFS_UUID_TREE_OBJECTID`
+    pub const UUID_TREE: u64 = 9;
+    /// `BTRFS_FREE_SPACE_TREE_OBJECTID`
+    pub const FREE_SPACE_TREE: u64 = 10;
+    /// `BTRFS_BLOCK_GROUP_TREE_OBJECTID`
+    pub const BLOCK_GROUP_TREE: u64 = 11;
+    /// `BTRFS_RAID_STRIPE_TREE_OBJECTID`
+    pub const RAID_STRIPE_TREE: u64 = 12;
+    /// `BTRFS_REMAP_TREE_OBJECTID`
+    pub const REMAP_TREE: u64 = 13;
+    /// `BTRFS_DEV_STATS_OBJECTID`
+    pub const DEV_STATS: u64 = 0;
+    /// `BTRFS_BALANCE_OBJECTID`
+    pub const BALANCE: u64 = (-4i64) as u64;
+    /// `BTRFS_ORPHAN_OBJECTID`
+    pub const ORPHAN: u64 = (-5i64) as u64;
+    /// `BTRFS_TREE_LOG_OBJECTID`
+    pub const TREE_LOG: u64 = (-6i64) as u64;
+    /// `BTRFS_TREE_LOG_FIXUP_OBJECTID`
+    pub const TREE_LOG_FIXUP: u64 = (-7i64) as u64;
+    /// `BTRFS_TREE_RELOC_OBJECTID`
+    pub const TREE_RELOC: u64 = (-8i64) as u64;
+    /// `BTRFS_DATA_RELOC_TREE_OBJECTID`
+    pub const DATA_RELOC_TREE: u64 = (-9i64) as u64;
+    /// `BTRFS_EXTENT_CSUM_OBJECTID`
+    pub const EXTENT_CSUM: u64 = (-10i64) as u64;
+    /// `BTRFS_FREE_SPACE_OBJECTID`
+    pub const FREE_SPACE: u64 = (-11i64) as u64;
+    /// `BTRFS_FREE_INO_OBJECTID`
+    pub const FREE_INO: u64 = (-12i64) as u64;
+    /// `BTRFS_CSUM_CHANGE_OBJECTID`
+    pub const CSUM_CHANGE: u64 = (-13i64) as u64;
+    /// `BTRFS_MULTIPLE_OBJECTIDS`
+    pub const MULTIPLE: u64 = (-255i64) as u64;
+    /// `BTRFS_FIRST_FREE_OBJECTID`
+    pub const FIRST_FREE: u64 = 256;
+    /// `BTRFS_LAST_FREE_OBJECTID`
+    pub const LAST_FREE: u64 = (-256i64) as u64;
+    /// `BTRFS_FIRST_CHUNK_TREE_OBJECTID`
+    pub const FIRST_CHUNK_TREE: u64 = 256;
+    /// `BTRFS_DEV_ITEMS_OBJECTID`
+    pub const DEV_ITEMS: u64 = 1;
+    /// `BTRFS_BTREE_INODE_OBJECTID`
+    pub const BTREE_INODE: u64 = 1;
+    /// `BTRFS_EMPTY_SUBVOL_DIR_OBJECTID`
+    pub const EMPTY_SUBVOL_DIR: u64 = 2;
+    /// `BTRFS_DEV_REPLACE_DEVID`
+    pub const DEV_REPLACE_DEVID: u64 = 0;
+}
+
+pub mod csum_type {
+    /// `BTRFS_CSUM_TYPE_CRC32`
+    pub const CRC32: u16 = 0;
+    /// `BTRFS_CSUM_TYPE_XXHASH`
+    pub const XXHASH: u16 = 1;
+    /// `BTRFS_CSUM_TYPE_SHA256`
+    pub const SHA256: u16 = 2;
+    /// `BTRFS_CSUM_TYPE_BLAKE2`
+    pub const BLAKE2: u16 = 3;
+}
+
+/// `btrfs_dir_item.type`
+pub mod file_type {
+    /// `BTRFS_FT_UNKNOWN`
+    pub const UNKNOWN: u8 = 0;
+    /// `BTRFS_FT_REG_FILE`
+    pub const REG_FILE: u8 = 1;
+    /// `BTRFS_FT_DIR`
+    pub const DIR: u8 = 2;
+    /// `BTRFS_FT_CHRDEV`
+    pub const CHRDEV: u8 = 3;
+    /// `BTRFS_FT_BLKDEV`
+    pub const BLKDEV: u8 = 4;
+    /// `BTRFS_FT_FIFO`
+    pub const FIFO: u8 = 5;
+    /// `BTRFS_FT_SOCK`
+    pub const SOCK: u8 = 6;
+    /// `BTRFS_FT_SYMLINK`
+    pub const SYMLINK: u8 = 7;
+    /// `BTRFS_FT_XATTR`
+    pub const XATTR: u8 = 8;
+    /// `BTRFS_FT_MAX`
+    pub const MAX: u8 = 9;
+    /// `BTRFS_FT_ENCRYPTED`
+    pub const ENCRYPTED: u8 = 0x80;
+}
+
+/// `btrfs_inode_item.flags`
+pub mod inode_flag {
+    /// `BTRFS_INODE_NODATASUM`
+    pub const NODATASUM: u64 = 1 << 0;
+    /// `BTRFS_INODE_NODATACOW`
+    pub const NODATACOW: u64 = 1 << 1;
+    /// `BTRFS_INODE_READONLY`
+    pub const READONLY: u64 = 1 << 2;
+    /// `BTRFS_INODE_NOCOMPRESS`
+    pub const NOCOMPRESS: u64 = 1 << 3;
+    /// `BTRFS_INODE_PREALLOC`
+    pub const PREALLOC: u64 = 1 << 4;
+    /// `BTRFS_INODE_SYNC`
+    pub const SYNC: u64 = 1 << 5;
+    /// `BTRFS_INODE_IMMUTABLE`
+    pub const IMMUTABLE: u64 = 1 << 6;
+    /// `BTRFS_INODE_APPEND`
+    pub const APPEND: u64 = 1 << 7;
+    /// `BTRFS_INODE_NODUMP`
+    pub const NODUMP: u64 = 1 << 8;
+    /// `BTRFS_INODE_NOATIME`
+    pub const NOATIME: u64 = 1 << 9;
+    /// `BTRFS_INODE_DIRSYNC`
+    pub const DIRSYNC: u64 = 1 << 10;
+    /// `BTRFS_INODE_COMPRESS`
+    pub const COMPRESS: u64 = 1 << 11;
+    /// `BTRFS_INODE_ENCRYPT`
+    pub const ENCRYPT: u64 = 1 << 12;
+    /// `BTRFS_INODE_ROOT_ITEM_INIT`
+    pub const ROOT_ITEM_INIT: u64 = 1 << 31;
+    /// `BTRFS_INODE_FLAG_MASK`
+    pub const MASK: u64 = NODATASUM
+        | NODATACOW
+        | READONLY
+        | NOCOMPRESS
+        | PREALLOC
+        | SYNC
+        | IMMUTABLE
+        | APPEND
+        | NODUMP
+        | NOATIME
+        | DIRSYNC
+        | COMPRESS
+        | ENCRYPT
+        | ROOT_ITEM_INIT;
+}
+
+pub mod inode_ro_flag {
+    /// `BTRFS_INODE_RO_VERITY`
+    pub const VERITY: u64 = 1 << 0;
+    /// `BTRFS_INODE_RO_FLAG_MASK`
+    pub const MASK: u64 = VERITY;
+}
+
+/// `btrfs_header.flags`
+pub mod header_flag {
+    /// `BTRFS_HEADER_FLAG_WRITTEN`
+    pub const WRITTEN: u64 = 1 << 0;
+    /// `BTRFS_HEADER_FLAG_RELOC`
+    pub const RELOC: u64 = 1 << 1;
+}
+
+/// `btrfs_super_block.flags`
+pub mod super_flag {
+    /// `BTRFS_SUPER_FLAG_ERROR`
+    pub const ERROR: u64 = 1 << 2;
+    /// `BTRFS_SUPER_FLAG_SEEDING`
+    pub const SEEDING: u64 = 1 << 32;
+    /// `BTRFS_SUPER_FLAG_METADUMP`
+    pub const METADUMP: u64 = 1 << 33;
+    /// `BTRFS_SUPER_FLAG_METADUMP_V2`
+    pub const METADUMP_V2: u64 = 1 << 34;
+    /// `BTRFS_SUPER_FLAG_CHANGING_FSID`
+    pub const CHANGING_FSID: u64 = 1 << 35;
+    /// `BTRFS_SUPER_FLAG_CHANGING_FSID_V2`
+    pub const CHANGING_FSID_V2: u64 = 1 << 36;
+    /// `BTRFS_SUPER_FLAG_CHANGING_BG_TREE`
+    pub const CHANGING_BG_TREE: u64 = 1 << 38;
+    /// `BTRFS_SUPER_FLAG_CHANGING_DATA_CSUM`
+    pub const CHANGING_DATA_CSUM: u64 = 1 << 39;
+    /// `BTRFS_SUPER_FLAG_CHANGING_META_CSUM`
+    pub const CHANGING_META_CSUM: u64 = 1 << 40;
+}
+
+/// `btrfs_extent_item.flags`
+pub mod extent_flag {
+    /// `BTRFS_EXTENT_FLAG_DATA`
+    pub const DATA: u64 = 1 << 0;
+    /// `BTRFS_EXTENT_FLAG_TREE_BLOCK`
+    pub const TREE_BLOCK: u64 = 1 << 1;
+    /// `BTRFS_BLOCK_FLAG_FULL_BACKREF`
+    pub const FULL_BACKREF: u64 = 1 << 8;
+    /// `BTRFS_EXTENT_FLAG_SUPER`
+    pub const SUPER: u64 = 1 << 48;
+}
+
+pub mod backref_rev {
+    /// `BTRFS_BACKREF_REV_MAX`
+    pub const MAX: u64 = 256;
+    /// `BTRFS_BACKREF_REV_SHIFT`
+    pub const SHIFT: u64 = 56;
+    /// `BTRFS_BACKREF_REV_MASK`
+    pub const MASK: u64 = (MAX - 1) << SHIFT;
+    /// `BTRFS_OLD_BACKREF_REV`
+    pub const OLD: u64 = 0;
+    /// `BTRFS_MIXED_BACKREF_REV`
+    pub const MIXED: u64 = 1;
+}
+
+/// `btrfs_file_extent_item.type`
+pub mod file_extent_type {
+    /// `BTRFS_FILE_EXTENT_INLINE`
+    pub const INLINE: u8 = 0;
+    /// `BTRFS_FILE_EXTENT_REG`
+    pub const REG: u8 = 1;
+    /// `BTRFS_FILE_EXTENT_PREALLOC`
+    pub const PREALLOC: u8 = 2;
+    /// `BTRFS_NR_FILE_EXTENT_TYPES`
+    pub const NR_TYPES: u8 = 3;
+}
+
+/// `btrfs_file_extent_item.compression`
+pub mod compress_type {
+    /// `BTRFS_COMPRESS_NONE`
+    pub const NONE: u8 = 0;
+    /// `BTRFS_COMPRESS_ZLIB`
+    pub const ZLIB: u8 = 1;
+    /// `BTRFS_COMPRESS_LZO`
+    pub const LZO: u8 = 2;
+    /// `BTRFS_COMPRESS_ZSTD`
+    pub const ZSTD: u8 = 3;
+    /// `BTRFS_COMPRESS_LAST`
+    pub const LAST: u8 = 4;
+}
+
+/// `btrfs_file_extent_item.encryption`
+pub mod encryption {
+    /// `BTRFS_ENCRYPTION_NONE`
+    pub const NONE: u8 = 0;
+    /// `BTRFS_ENCRYPTION_FSCRYPT`
+    pub const FSCRYPT: u8 = 1;
+    /// `BTRFS_NR_ENCRYPTION_TYPES`
+    pub const NR_TYPES: u8 = 2;
+}
+
+/// `btrfs_free_space_entry.type`
+pub mod free_space_entry_type {
+    /// `BTRFS_FREE_SPACE_EXTENT`
+    pub const EXTENT: u8 = 1;
+    /// `BTRFS_FREE_SPACE_BITMAP`
+    pub const BITMAP: u8 = 2;
+}
+
+/// `btrfs_free_space_info.flags`
+pub mod free_space_info_flag {
+    /// `BTRFS_FREE_SPACE_USING_BITMAPS`
+    pub const USING_BITMAPS: u32 = 1 << 0;
+}
+
+/// `btrfs_root_item.flags`
+pub mod root_flag {
+    /// `BTRFS_ROOT_SUBVOL_RDONLY`
+    pub const SUBVOL_RDONLY: u64 = 1 << 0;
+    /// `BTRFS_ROOT_SUBVOL_DEAD`
+    pub const SUBVOL_DEAD: u64 = 1 << 48;
+}
+
+/// `btrfs_chunk.type` and `btrfs_block_group_item.flags`
+pub mod block_group {
+    /// `BTRFS_BLOCK_GROUP_DATA`
+    pub const DATA: u64 = 1 << 0;
+    /// `BTRFS_BLOCK_GROUP_SYSTEM`
+    pub const SYSTEM: u64 = 1 << 1;
+    /// `BTRFS_BLOCK_GROUP_METADATA`
+    pub const METADATA: u64 = 1 << 2;
+    /// `BTRFS_BLOCK_GROUP_RAID0`
+    pub const RAID0: u64 = 1 << 3;
+    /// `BTRFS_BLOCK_GROUP_RAID1`
+    pub const RAID1: u64 = 1 << 4;
+    /// `BTRFS_BLOCK_GROUP_DUP`
+    pub const DUP: u64 = 1 << 5;
+    /// `BTRFS_BLOCK_GROUP_RAID10`
+    pub const RAID10: u64 = 1 << 6;
+    /// `BTRFS_BLOCK_GROUP_RAID5`
+    pub const RAID5: u64 = 1 << 7;
+    /// `BTRFS_BLOCK_GROUP_RAID6`
+    pub const RAID6: u64 = 1 << 8;
+    /// `BTRFS_BLOCK_GROUP_RAID1C3`
+    pub const RAID1C3: u64 = 1 << 9;
+    /// `BTRFS_BLOCK_GROUP_RAID1C4`
+    pub const RAID1C4: u64 = 1 << 10;
+    /// `BTRFS_BLOCK_GROUP_REMAPPED`
+    pub const REMAPPED: u64 = 1 << 11;
+    /// `BTRFS_BLOCK_GROUP_METADATA_REMAP`
+    pub const METADATA_REMAP: u64 = 1 << 12;
+    /// `BTRFS_AVAIL_ALLOC_BIT_SINGLE`
+    pub const AVAIL_ALLOC_BIT_SINGLE: u64 = 1 << 48;
+    /// `BTRFS_SPACE_INFO_GLOBAL_RSV`
+    pub const SPACE_INFO_GLOBAL_RSV: u64 = 1 << 49;
+    /// `BTRFS_BLOCK_GROUP_RESERVED`
+    pub const RESERVED: u64 = AVAIL_ALLOC_BIT_SINGLE | SPACE_INFO_GLOBAL_RSV;
+    /// `BTRFS_BLOCK_GROUP_TYPE_MASK`
+    pub const TYPE_MASK: u64 = DATA | SYSTEM | METADATA | METADATA_REMAP;
+    /// `BTRFS_BLOCK_GROUP_PROFILE_MASK`
+    pub const PROFILE_MASK: u64 = RAID0 | RAID1 | RAID1C3 | RAID1C4 | RAID5 | RAID6 | DUP | RAID10;
+    /// `BTRFS_BLOCK_GROUP_RAID56_MASK`
+    pub const RAID56_MASK: u64 = RAID5 | RAID6;
+    /// `BTRFS_BLOCK_GROUP_RAID1_MASK`
+    pub const RAID1_MASK: u64 = RAID1 | RAID1C3 | RAID1C4;
+    /// `BTRFS_EXTENDED_PROFILE_MASK`
+    pub const EXTENDED_PROFILE_MASK: u64 = PROFILE_MASK | AVAIL_ALLOC_BIT_SINGLE;
+}
+
+pub mod qgroup {
+    /// `BTRFS_QGROUP_LEVEL_SHIFT`
+    pub const LEVEL_SHIFT: u64 = 48;
+    /// `BTRFS_QGROUP_STATUS_VERSION`
+    pub const STATUS_VERSION: u64 = 1;
+}
+
+/// `btrfs_qgroup_status_item.flags`
+pub mod qgroup_status_flag {
+    /// `BTRFS_QGROUP_STATUS_FLAG_ON`
+    pub const ON: u64 = 1 << 0;
+    /// `BTRFS_QGROUP_STATUS_FLAG_RESCAN`
+    pub const RESCAN: u64 = 1 << 1;
+    /// `BTRFS_QGROUP_STATUS_FLAG_INCONSISTENT`
+    pub const INCONSISTENT: u64 = 1 << 2;
+    /// `BTRFS_QGROUP_STATUS_FLAG_SIMPLE_MODE`
+    pub const SIMPLE_MODE: u64 = 1 << 3;
+    /// `BTRFS_QGROUP_STATUS_FLAGS_MASK`
+    pub const MASK: u64 = ON | RESCAN | INCONSISTENT | SIMPLE_MODE;
+}
+
+/// `btrfs_super_block.compat_ro_flags`
+pub mod compat_ro {
+    /// `BTRFS_FEATURE_COMPAT_RO_FREE_SPACE_TREE`
+    pub const FREE_SPACE_TREE: u64 = 1 << 0;
+    /// `BTRFS_FEATURE_COMPAT_RO_FREE_SPACE_TREE_VALID`
+    pub const FREE_SPACE_TREE_VALID: u64 = 1 << 1;
+    /// `BTRFS_FEATURE_COMPAT_RO_VERITY`
+    pub const VERITY: u64 = 1 << 2;
+    /// `BTRFS_FEATURE_COMPAT_RO_BLOCK_GROUP_TREE`
+    pub const BLOCK_GROUP_TREE: u64 = 1 << 3;
+}
+
+/// `btrfs_super_block.incompat_flags`
+pub mod incompat {
+    /// `BTRFS_FEATURE_INCOMPAT_MIXED_BACKREF`
+    pub const MIXED_BACKREF: u64 = 1 << 0;
+    /// `BTRFS_FEATURE_INCOMPAT_DEFAULT_SUBVOL`
+    pub const DEFAULT_SUBVOL: u64 = 1 << 1;
+    /// `BTRFS_FEATURE_INCOMPAT_MIXED_GROUPS`
+    pub const MIXED_GROUPS: u64 = 1 << 2;
+    /// `BTRFS_FEATURE_INCOMPAT_COMPRESS_LZO`
+    pub const COMPRESS_LZO: u64 = 1 << 3;
+    /// `BTRFS_FEATURE_INCOMPAT_COMPRESS_ZSTD`
+    pub const COMPRESS_ZSTD: u64 = 1 << 4;
+    /// `BTRFS_FEATURE_INCOMPAT_BIG_METADATA`
+    pub const BIG_METADATA: u64 = 1 << 5;
+    /// `BTRFS_FEATURE_INCOMPAT_EXTENDED_IREF`
+    pub const EXTENDED_IREF: u64 = 1 << 6;
+    /// `BTRFS_FEATURE_INCOMPAT_RAID56`
+    pub const RAID56: u64 = 1 << 7;
+    /// `BTRFS_FEATURE_INCOMPAT_SKINNY_METADATA`
+    pub const SKINNY_METADATA: u64 = 1 << 8;
+    /// `BTRFS_FEATURE_INCOMPAT_NO_HOLES`
+    pub const NO_HOLES: u64 = 1 << 9;
+    /// `BTRFS_FEATURE_INCOMPAT_METADATA_UUID`
+    pub const METADATA_UUID: u64 = 1 << 10;
+    /// `BTRFS_FEATURE_INCOMPAT_RAID1C34`
+    pub const RAID1C34: u64 = 1 << 11;
+    /// `BTRFS_FEATURE_INCOMPAT_ZONED`
+    pub const ZONED: u64 = 1 << 12;
+    /// `BTRFS_FEATURE_INCOMPAT_EXTENT_TREE_V2`
+    pub const EXTENT_TREE_V2: u64 = 1 << 13;
+    /// `BTRFS_FEATURE_INCOMPAT_RAID_STRIPE_TREE`
+    pub const RAID_STRIPE_TREE: u64 = 1 << 14;
+    /// `BTRFS_FEATURE_INCOMPAT_ENCRYPT`
+    pub const ENCRYPT: u64 = 1 << 15;
+    /// `BTRFS_FEATURE_INCOMPAT_SIMPLE_QUOTA`
+    pub const SIMPLE_QUOTA: u64 = 1 << 16;
+    /// `BTRFS_FEATURE_INCOMPAT_REMAP_TREE`
+    pub const REMAP_TREE: u64 = 1 << 17;
+}
+
+/// `btrfs_balance_item.flags`
+pub mod balance {
+    /// `BTRFS_BALANCE_DATA`
+    pub const DATA: u64 = 1 << 0;
+    /// `BTRFS_BALANCE_SYSTEM`
+    pub const SYSTEM: u64 = 1 << 1;
+    /// `BTRFS_BALANCE_METADATA`
+    pub const METADATA: u64 = 1 << 2;
+    /// `BTRFS_BALANCE_TYPE_MASK`
+    pub const TYPE_MASK: u64 = DATA | SYSTEM | METADATA;
+    /// `BTRFS_BALANCE_FORCE`
+    pub const FORCE: u64 = 1 << 3;
+    /// `BTRFS_BALANCE_RESUME`
+    pub const RESUME: u64 = 1 << 4;
+}
+
+/// `btrfs_disk_balance_args.flags`
+pub mod balance_args {
+    /// `BTRFS_BALANCE_ARGS_PROFILES`
+    pub const PROFILES: u64 = 1 << 0;
+    /// `BTRFS_BALANCE_ARGS_USAGE`
+    pub const USAGE: u64 = 1 << 1;
+    /// `BTRFS_BALANCE_ARGS_DEVID`
+    pub const DEVID: u64 = 1 << 2;
+    /// `BTRFS_BALANCE_ARGS_DRANGE`
+    pub const DRANGE: u64 = 1 << 3;
+    /// `BTRFS_BALANCE_ARGS_VRANGE`
+    pub const VRANGE: u64 = 1 << 4;
+    /// `BTRFS_BALANCE_ARGS_LIMIT`
+    pub const LIMIT: u64 = 1 << 5;
+    /// `BTRFS_BALANCE_ARGS_LIMIT_RANGE`
+    pub const LIMIT_RANGE: u64 = 1 << 6;
+    /// `BTRFS_BALANCE_ARGS_STRIPES_RANGE`
+    pub const STRIPES_RANGE: u64 = 1 << 7;
+    /// `BTRFS_BALANCE_ARGS_CONVERT`
+    pub const CONVERT: u64 = 1 << 8;
+    /// `BTRFS_BALANCE_ARGS_SOFT`
+    pub const SOFT: u64 = 1 << 9;
+    /// `BTRFS_BALANCE_ARGS_USAGE_RANGE`
+    pub const USAGE_RANGE: u64 = 1 << 10;
+    /// `BTRFS_BALANCE_ARGS_MASK`
+    pub const MASK: u64 = PROFILES
+        | USAGE
+        | DEVID
+        | DRANGE
+        | VRANGE
+        | LIMIT
+        | LIMIT_RANGE
+        | STRIPES_RANGE
+        | USAGE_RANGE;
+}
+
+/// `btrfs_dev_replace_item`
+pub mod dev_replace {
+    /// `BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_ALWAYS`
+    pub const CONT_READING_FROM_SRCDEV_MODE_ALWAYS: u64 = 0;
+    /// `BTRFS_DEV_REPLACE_ITEM_CONT_READING_FROM_SRCDEV_MODE_AVOID`
+    pub const CONT_READING_FROM_SRCDEV_MODE_AVOID: u64 = 1;
+    /// `BTRFS_IOCTL_DEV_REPLACE_STATE_NEVER_STARTED`
+    pub const STATE_NEVER_STARTED: u64 = 0;
+    /// `BTRFS_IOCTL_DEV_REPLACE_STATE_STARTED`
+    pub const STATE_STARTED: u64 = 1;
+    /// `BTRFS_IOCTL_DEV_REPLACE_STATE_FINISHED`
+    pub const STATE_FINISHED: u64 = 2;
+    /// `BTRFS_IOCTL_DEV_REPLACE_STATE_CANCELED`
+    pub const STATE_CANCELED: u64 = 3;
+    /// `BTRFS_IOCTL_DEV_REPLACE_STATE_SUSPENDED`
+    pub const STATE_SUSPENDED: u64 = 4;
+}
+
+/// Indexes into `btrfs_dev_stats_item.values`
+pub mod dev_stat {
+    /// `BTRFS_DEV_STAT_WRITE_ERRS`
+    pub const WRITE_ERRS: usize = 0;
+    /// `BTRFS_DEV_STAT_READ_ERRS`
+    pub const READ_ERRS: usize = 1;
+    /// `BTRFS_DEV_STAT_FLUSH_ERRS`
+    pub const FLUSH_ERRS: usize = 2;
+    /// `BTRFS_DEV_STAT_CORRUPTION_ERRS`
+    pub const CORRUPTION_ERRS: usize = 3;
+    /// `BTRFS_DEV_STAT_GENERATION_ERRS`
+    pub const GENERATION_ERRS: usize = 4;
+}
+
+/// Offset of the primary superblock (`BTRFS_SUPER_INFO_OFFSET`, `ctree.h`).
+pub const SUPER_INFO_OFFSET: u64 = SZ_64K as u64;
+/// Size of the superblock (`BTRFS_SUPER_INFO_SIZE`, `ctree.h`).
+pub const SUPER_INFO_SIZE: usize = SZ_4K;
+/// Number of superblock copies (`BTRFS_SUPER_MIRROR_MAX`, `disk-io.h`).
+pub const SUPER_MIRROR_MAX: usize = 3;
+/// Mirror spacing shift (`BTRFS_SUPER_MIRROR_SHIFT`, `disk-io.h`).
+pub const SUPER_MIRROR_SHIFT: u32 = 12;
diff --git a/rust/src/disk/mod.rs b/rust/src/disk/mod.rs
new file mode 100644
index 000000000000..6e7f2329e26b
--- /dev/null
+++ b/rust/src/disk/mod.rs
@@ -0,0 +1,20 @@
+//! btrfs on-disk format definitions.
+//!
+//! Plain `#[repr(C)]` structs with little-endian integer fields, mirroring
+//! `kernel-shared/uapi/btrfs_tree.h`, in the same order. Struct and field names
+//! are the C names without the `btrfs_` prefix, in Rust casing. Every struct
+//! has a compile-time size check. There is no I/O and no parsing logic here;
+//! read them with `zerocopy`, e.g. `SuperBlock::ref_from_bytes(buf)`.
+//!
+//! Flexible array members (`btrfs_leaf`, `btrfs_node`, `btrfs_stripe_extent`)
+//! have no struct: a leaf is a [`Header`] followed by [`Item`]s, a node a header
+//! followed by [`KeyPtr`]s, and a stripe extent is a sequence of
+//! [`RaidStride`]. Trailing names and extra stripes (`btrfs_inode_ref`,
+//! `btrfs_dir_item`, `btrfs_chunk`, ...) follow the fixed part in the item
+//! payload.
+
+pub mod btrfs_tree;
+pub mod consts;
+
+pub use btrfs_tree::*;
+pub use zerocopy::little_endian::{U16 as Le16, U32 as Le32, U64 as Le64};
diff --git a/rust/src/lib.rs b/rust/src/lib.rs
new file mode 100644
index 000000000000..d7c1e85fa6ae
--- /dev/null
+++ b/rust/src/lib.rs
@@ -0,0 +1,6 @@
+//! Experimental Rust implementation of btrfs-progs.
+//!
+//! [`disk`] has the on-disk format. The commands are in the binary.
+
+pub mod disk;
+pub mod sizes;
diff --git a/rust/src/sizes.rs b/rust/src/sizes.rs
new file mode 100644
index 000000000000..af4d44cbf5f5
--- /dev/null
+++ b/rust/src/sizes.rs
@@ -0,0 +1,14 @@
+//! Generic binary size constants mirroring `<linux/sizes.h>`.
+
+pub const SZ_1K: usize = 1024;
+pub const SZ_2K: usize = 2 * 1024;
+pub const SZ_4K: usize = 4 * 1024;
+pub const SZ_8K: usize = 8 * 1024;
+pub const SZ_16K: usize = 16 * 1024;
+pub const SZ_32K: usize = 32 * 1024;
+pub const SZ_64K: usize = 64 * 1024;
+
+pub const SZ_1M: usize = 1024 * 1024;
+pub const SZ_2M: usize = 2 * 1024 * 1024;
+pub const SZ_4M: usize = 4 * 1024 * 1024;
+pub const SZ_1G: usize = 1024 * 1024 * 1024;
diff --git a/rust/tests/parse.rs b/rust/tests/parse.rs
new file mode 100644
index 000000000000..28dc77695ca6
--- /dev/null
+++ b/rust/tests/parse.rs
@@ -0,0 +1,82 @@
+use btrfs_rs::disk::consts::{magic, objectid};
+use btrfs_rs::disk::{
+    DiskBalanceArgs, DiskKey, Header, Key, KeyType, RootItem, SuperBlock, LEGACY_ROOT_ITEM_SIZE,
+};
+use btrfs_rs::sizes::*;
+use zerocopy::{FromBytes, FromZeros, IntoBytes};
+
+#[test]
+fn superblock_roundtrip() {
+    let mut sb = SuperBlock::new_zeroed();
+    sb.magic = magic::BTRFS.into();
+    sb.nodesize = (SZ_16K as u32).into();
+    sb.label[..4].copy_from_slice(b"test");
+    sb.super_roots[3].tree_root_level = 2;
+
+    let bytes = sb.as_bytes();
+    assert_eq!(bytes.len(), SZ_4K);
+
+    let parsed = SuperBlock::ref_from_bytes(bytes).unwrap();
+    assert_eq!(parsed.magic.get(), magic::BTRFS);
+    assert_eq!(parsed.nodesize.get(), SZ_16K as u32);
+    assert_eq!(&parsed.label[..4], b"test");
+    assert_eq!(parsed.super_roots[3].tree_root_level, 2);
+    assert!(SuperBlock::ref_from_bytes(&bytes[..(SZ_4K - 1)]).is_err());
+}
+
+#[test]
+fn parse_at_unaligned_offset() {
+    let mut hdr = Header::new_zeroed();
+    hdr.bytenr = 0x1234_5678_9abc.into();
+    hdr.nritems = 7.into();
+
+    let mut buf = vec![0u8; 1 + size_of::<Header>()];
+    buf[1..].copy_from_slice(hdr.as_bytes());
+
+    let parsed = Header::ref_from_bytes(&buf[1..]).unwrap();
+    assert_eq!(parsed.bytenr.get(), 0x1234_5678_9abc);
+    assert_eq!(parsed.nritems.get(), 7);
+}
+
+#[test]
+fn key_order_and_conversion() {
+    let a = Key {
+        objectid: 5,
+        r#type: KeyType::INODE_ITEM,
+        offset: u64::MAX,
+    };
+    let b = Key {
+        objectid: 5,
+        r#type: KeyType::INODE_REF,
+        offset: 0,
+    };
+    let c = Key {
+        objectid: objectid::BALANCE,
+        r#type: KeyType::TEMPORARY_ITEM,
+        offset: 0,
+    };
+    assert!(a < b && b < c);
+
+    let disk = DiskKey::from(&c);
+    assert_eq!(disk.as_bytes().len(), 17);
+    assert_eq!(Key::from(&disk), c);
+    assert_eq!(KeyType::BALANCE_ITEM, KeyType::TEMPORARY_ITEM);
+}
+
+#[test]
+fn legacy_root_item_is_a_prefix() {
+    assert!(LEGACY_ROOT_ITEM_SIZE < size_of::<RootItem>());
+    assert_eq!(LEGACY_ROOT_ITEM_SIZE, 239);
+}
+
+#[test]
+fn balance_args_union_views() {
+    let mut args = DiskBalanceArgs::new_zeroed();
+    args.usage = (5u64 | (9u64 << 32)).into();
+    args.limit = (7u64 | (11u64 << 32)).into();
+    assert_eq!((args.usage_min(), args.usage_max()), (5, 9));
+    assert_eq!((args.limit_min(), args.limit_max()), (7, 11));
+
+    let bytes = args.as_bytes();
+    assert_eq!(&bytes[8..16], &[5, 0, 0, 0, 9, 0, 0, 0]);
+}
-- 
2.56.1

