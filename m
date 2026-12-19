Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663296;
	b=atx97M3DPvx//7FKJEeuWCfRjRafvfvA5GFfgRKGNS9d6YHHffpDEGQqmRJ0gEEnbHIA
	 YSih/mQhIsIPzxWYp/conkJpfIBO248AmeUoW48D+IHa7EAEGFM3kPj8yuSif/MfEvB1K
	 MfTHVHUZRBSSwdczDwHdzQ+XcAjuAN49J4lA+IH47hKE9smrFvjztlk6GvLOZBb0PQioi
	 CvHnTm2+LtzzyylkR1+WinLnXSwksxkud55uxAnZQxccEOdFanSFJHG0e8sCXMiDmzUi5
	 6r5DczNUU8gxErtB93qH6WObJ6MgvBSB3XM/F0j52UblxwTWcaAhaxMZa5r4c1K+4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663296;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=0Bkve4/X+JsJBwo2YOzuUYC8GFedD5Qcvuuynr1wAYs=;
	b=XB3DyZi1FcjfFG+2Z/jU3OQCfCe43wLNh/T7kh5WwXjkOj4mwoair1G5ySg4KAHrI8rf
	 K0QCcJww+vgQ8KokZB+S1CxBKoGJ59hYL1qOqUay+YKV3aGZXXB+wpt5d+2oGGPV+g0Za
	 l1drVgyJjoc45a19dvi1sbfCMk65BkCQ6JQv5B+MKGjkonG8xjFaV7xv12uC+/s7t9349
	 rcYGMfra1HB1iHlF7zRTXzyxwp+7I8rzA8PNXDuScNoJ81W3aYCNbYkjPeLt1k6xtZIkN
	 gXkfShT5U6ZJ8HNOEjdTKBMJB0gjrJMDlxds1+kDzcp5Y3kMFjVuO9kwKgKxzGJR9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mdxTODIV;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DzUxt83k;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30AD606A32D;
	Sat, 19 Dec 2026 06:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=mdxTODIV;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DzUxt83k
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id F28811F796;
	Sat, 19 Dec 2026 06:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797663294; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0Bkve4/X+JsJBwo2YOzuUYC8GFedD5Qcvuuynr1wAYs=;
	b=mdxTODIVoi9WRJu6h4L212QNucacQe+Ed1+BLWHS7fX+8fisqOjC90aO080Z5+hlbOjz1B
	FmASgxh2IuMvV4KblktHKPu3yfxh+9o0lulTuzAQfl5Dwuxbwt+0dyLFDB/WRRKnA81gjQ
	TpKG6YexDIB47V4zCP3cIzgpozNEmSE=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=DzUxt83k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797663292; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0Bkve4/X+JsJBwo2YOzuUYC8GFedD5Qcvuuynr1wAYs=;
	b=DzUxt83kER5fX7sODeFuTLOcwgWYPUY9i5/nDhJ0M38ac7eGcykmVm/6Dak/HAlOSRhemF
	b5gdzRYvcleC6gKxCdWj+xgvwIQefb1BTtEThd7OEP4kEexVNEPbER26gtng58/9WvPuI6
	Ery/uGk11Iah50bY0y80Ie85b0bvtyE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E30811363A;
	Sat, 19 Dec 2026 06:54:52 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +Eq3NDwqJmvnFwAAD6G6ig
	(envelope-from <dsterba@suse.com>); Sat, 19 Dec 2026 06:54:52 +0000
From: David Sterba <dsterba@suse.com>
To: torvalds@linux-foundation.org
Cc: David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] Btrfs updates for 7.5
Date: Sat, 19 Dec 2026 07:54:42 +0100
Message-ID: <cover.1797662440.git.dsterba@suse.com>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: F28811F796
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -12.51

Hi,

please pull the following btrfs changes. Thanks.

User visible changes:

- move async data checksum calculation out of experimental config, avoid
  indirection to another work queue and calculate checksums at
  submission time, the performance impact depends on workload and CPU
  speed

- new flag to LOGICAL_INO_V2 ioctl to avoid some tree locks when
  resolving backreferences and to search the commit root

- add support for idmapped mounts to defrag ioctl

- tree-checker enhancements
  - prepare validation of stripe length of chunks
  - validate qgroup status item
  - verify that chunk stripe layout and profile match

- add support for FS_IOC_GETFSUUID ioctl

Performance updates:

- improve efficiency of mount time checks of possible degradable RW
  mount, iterate rb-tree instead of repeated lookups

- minor speedup during defrag in case of b-tree items of inode are
  interleaved with large directory items

- faster reclaim of free space bitmaps after rewriting a heavily
  fragmented file

- heuristic for placement of new files to separate zones, improves
  parallel writers and reduces need for zone reclaim

- the checksum offloading affects performance,

Core changes:

- preparatory work for configurable stripe length, now constant, will be
  configurable in the future

- add dedicated zstd compression workspace for maximum level, a fallback
  for possibly failing memory allocations

- fix potential race of reading device stats and device removal

- split_item() avoids kmalloc and does changes in-place, negligible
  slowdown but improved stability regarding allocations and potential
  failures

- refactoring, cleanups, error and debugging message updates, resource
  leak fixes

Notable fixes:

- for NFS, honor NOCMTIME mode so timestamps are not updated when the
  delegation does not want to

- reject rename exchange operations on stub subvolumes

- when compression + level is used in defrag, set incompat bit so it's
  not missed in case the compression has never been used on the
  filesystem

- honor requested NOWAIT mode for async buffered writes

- in raid56, fix bio lifetime handling and some error states

- replace set_blocksize() with validation, we don't use buffer heads for
  superblock IO, fix lockdep warnings

- explicitly use RCU protection in the device info ioctl when traversing
  devices

- skip trimming target device of replace

- fix periodic reclaim condition to consider plain freed bytes, so it
  does not skip potential block groups to reclaim

- in subvol sync ioctl fix reversed peek last and first from the deleted
  subvolume list

- properly restore subvolume deletion progress after resume

- various fsync corner case fixes

----------------------------------------------------------------
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.5-tag

for you to fetch changes up to c14c62ee82a2099816364c55cb3567172f1ccdf1:

  btrfs: fix NULL end_io call when submitting a repair read fails (2026-12-14 17:09:36 +0100)

----------------------------------------------------------------
Adrián García Casado (2):
      btrfs: add __printf and __cold attributes to do_abort_log_replay()
      btrfs: unify __printf and __cold annotations on error reporting definitions

Alexander Mikhalitsyn (1):
      btrfs: use super_set_uuid to support FS_IOC_GETFSUUID

Boris Burkov (4):
      btrfs: scrub: release the commit root paths before pausing
      btrfs: arm periodic reclaim on bytes freed, not net bytes freed
      btrfs: arm periodic reclaim when it is enabled
      btrfs: add __GFP_NOFAIL to the kvmalloc in split_item

Dongjiang Zhu (3):
      btrfs: remove redundant level checks in insert_ptr()
      btrfs: zoned: remove obsolete non-data block group activation helper
      btrfs: zoned: serialize zone finishing per block group

Elias Jernberg (1):
      btrfs: speed up steal_from_bitmap_to_front() with a backward word scan

Elkin Cruz (1):
      btrfs: tree-checker: verify tree_block_info bounds in check_extent_item()

Ernest Borowski (2):
      btrfs: do not split COW direct writes at old extent boundaries
      btrfs: let COW direct writes start on a compressed extent

Filipe Manana (45):
      btrfs: scrub: allocate stripe buffer with GFP_KERNEL
      btrfs: scrub: remove unused first_free member from struct scrub_ctx
      btrfs: remove redundant space_info assignment in btrfs_add_bg_to_space_info()
      btrfs: remove fs_info argument from btrfs_add_bg_to_space_info()
      btrfs: zlib: use memcpy_from_folio() in copy_data_into_buffer()
      btrfs: lzo: use memcpy_to_folio() in copy_compressed_data_to_bio()
      btrfs: zstd: pass fs_info to btrfs_warn() on failure to allocate workspace manager
      btrfs: zstd: remove unnecessary early return in reclaim function
      btrfs: improve the algorithmic efficiency of btrfs_check_rw_degradable()
      btrfs: add missing unlikely tag to branches leading to transaction aborts
      btrfs: fix race between getting device stats and removing device
      btrfs: fix RCU usage in btrfs_ioctl_dev_info()
      btrfs: fix incorrect memory copying in BTRFS_IOC_GET_SUPPORTED_FEATURES
      btrfs: use AUTO_KFREE() in btrfs_control_ioctl()
      btrfs: fix double free of reserved data space on error in btrfs_zero_range()
      btrfs: fix leak of roots in dropped_roots list after transaction abort
      btrfs: assign boolean literals to fragmented field of btrfs_free_cluster
      btrfs: use boolean types in struct btrfs_dev_replace
      btrfs: use boolean type for struct btrfs_device::dev_stats_valid
      btrfs: fix race between setting attributes and writeback with compress attempt
      btrfs: reject rename exchange operations with subvolume stubs
      btrfs: verity: don't end transaction handle while having a path with locks
      btrfs: fix inconsistent state after failure to delete orphan in finish_verity()
      btrfs: fix error path in nocow_one_range() that leads to inode block reserve leak
      btrfs: fix error path in cow_one_range() that leads to inode block reserve leak
      btrfs: fix extent range cleanup on error in run_delalloc_nocow()
      btrfs: avoid iotree ops when not passing bits to extent_clear_unlock_delalloc()
      btrfs: avoid page cache walking with no page ops extent_clear_unlock_delalloc()
      btrfs: avoid page cache walking for single folio in extent_clear_unlock_delalloc()
      btrfs: free path earlier in run_delalloc_nocow()
      btrfs: verity: skip next leaf search if we have no more key bytes to read
      btrfs: factor out code to log csums from csum root into a helper
      btrfs: remove redundant log_root parameter from log_csums()
      btrfs: factor out code to log csums from ordered extent into a helper
      btrfs: simplify ordered extent iteration when logging csums
      btrfs: warn when we don't find all the csums we need to log in the csum root
      btrfs: warn when we don't find all the csums we need to log in an ordered extent
      btrfs: don't clear dio locked bit when releasing folio
      btrfs: remove last_em_start from btrfs_bio_ctrl and simplify btrfs_do_readpage()
      btrfs: avoid unnecessary extent state allocation when unlocking range
      btrfs: fix folio preparation for nowait buffered writes
      btrfs: fix stale PAGECACHE_TAG_DIRTY on folios straddling i_size
      btrfs: do iput on failure to allocate path in btrfs_remove_free_space_inode()
      btrfs: fix race between removing a qgroup and sysfs access
      btrfs: remove obsolete tree_root check from btrfs_remove_ordered_extent()

Haoli Zhang (1):
      btrfs: grab inode before dropping lock in btrfs_destroy_delalloc_inodes()

Jeff Layton (4):
      btrfs: honor FMODE_NOCMTIME in btrfs_write_check()
      btrfs: honor FMODE_NOCMTIME when punching holes
      btrfs: honor FMODE_NOCMTIME in fallocate
      btrfs: honor FMODE_NOCMTIME when cloning

Joanne Koong (1):
      btrfs: add LOGICAL_INO_V2 flag for avoiding the tree modification log

Johannes Thumshirn (10):
      btrfs: force a transaction commit when fsyncing stripe-tree extents
      btrfs: zoned: search for hinted block-group in prepare_allocation_zoned
      btrfs: zoned: save last allocation as placement hint
      btrfs: zoned: allocate a new block-group per file
      btrfs: zoned: try to fill hinted block-groups
      btrfs: zoned: break concurrent chunk allocation race
      btrfs: zoned: don't wait for a zone finish after a filesystem error
      btrfs: zoned: don't double unlock folios when cow_file_range fails
      btrfs: zoned: fix double zone finish scheduling detection after zone reset
      btrfs: zoned: keep active zones for a metadata block-group switch

Josef Bacik (6):
      btrfs: don't drop the error of the last split bio
      btrfs: clear dirty blocks after a delalloc failure
      btrfs: make fsync wait for all incomplete COW writes
      btrfs: wait for ordered extent IO in fast fsync
      btrfs: don't report success for a skipped log sync
      btrfs: don't trim the target of a device replace

Karthick Kumaran (1):
      btrfs: skip the subvol_sem write lock for a no-op subvolume flags change

Kyuwon Cho (2):
      btrfs: avoid divide errors in device replace status
      btrfs: release path when directory item lookup misses

Linus Torvalds (1):
      btrfs: remove pointless prealloc in btrfs_add_inode_to_root

Mark Korenberg (1):
      btrfs: tag tree block repair writes with REQ_META

Melon Liu (1):
      btrfs: fix deadlocks with transaction commit when cloning inline extents

Miroslav Cimerman (11):
      btrfs: raid56: fix use-after-free when waking up the rbio I/O waiter
      btrfs: fix use-after-free in the raid stripe tree commit root search
      btrfs: zoned: do not fail an ordered extent on a zone finish error
      btrfs: zoned: tolerate a failed zone finish on a full block group
      btrfs: zoned: do not WARN when zones fail to finish before relocation
      btrfs: zoned: fix deadlock between freeze and RECLAIM_ZONES
      btrfs: start writeback of relocated data before dirty throttling
      btrfs: fix fsync returning before the log is committed
      btrfs: fix fsync of an evicted file logged only as existing
      btrfs: zoned: don't rewind alloc_offset past a later allocation
      btrfs: fix NULL end_io call when submitting a repair read fails

Peter Lamberg (1):
      btrfs: keep drop_progress when resuming snapshot deletion

Qu Wenruo (43):
      btrfs: rename btrfs_chunk_map::stripe_size
      btrfs: rename stripe_size inside volumes.c
      btrfs: reject existing chunks that don't match
      btrfs: lzo: remove the special handling inside one fs block
      btrfs: make chunk size validation to be simpler
      btrfs: reduce the width of num_stripes and sub_stripes
      btrfs: load the on-disk btrfs_chunk::stripe_len
      btrfs: add btrfs_io_context::stripe_len and load it
      btrfs: change scrub to use stripe_len
      btrfs: add a new 'stripe_len' parameter to btrfs_stripe_nr_to_offset()
      btrfs: convert volumes.c and block-group.c to use map->stripe_len
      btrfs: convert raid56.c to use rbio->bioc->stripe_len
      btrfs: convert zoned.c to use map->stripe_len
      btrfs: introduce extra limits on btrfs_chunk::stripe_len
      btrfs: remove BUG*() from raid56.c
      btrfs: introduce rbio_nr_data_sectors() helper
      btrfs: add stripe_len < PAGE_SIZE support for steal_rbio()
      btrfs: add stripe_len < PAGE_SIZE support for alloc_rbio_*_pages()
      btrfs: raid56: fix racy bio_list changes for failed RMW rbio
      btrfs: raid56: don't cache rbio if an error is hit
      btrfs: validate but do not set bdev blocksize
      btrfs: return error immediately for btrfs_validate_super()
      btrfs: make sure the eb debug info is before the WARN_ON_ONCE()
      btrfs: zstd: use a dedicated hidden max level workspace
      btrfs: fix an off-by-one bug when reading backup supers
      btrfs: handle errors of btrfs_next_leaf() in create_remap_tree_entries()
      btrfs: defrag: break the loop early in defrag_get_extent()
      btrfs: scrub: fix use-after-free when waking up the repair waiter
      btrfs: scrub: fix use-after-free when waking up the stripe I/O waiter
      btrfs: qgroup: handle the transaction commit error during rescan
      btrfs: qgroup: ensure the qgroup rescan messages are always shown
      btrfs: qgroup: show the "qgroup scan cancelled" message correctly
      btrfs: reject too high tree level during backref walk
      btrfs: avoid NULL-ptr-dreference after a lowest_level search
      btrfs: fix an ASSERT() race with async csum generation
      btrfs: make btrfs_fs_info::workers to be a regular workqueue
      btrfs: move async data csum generation out of experimental features
      btrfs: warn about interrupted device removal at mount time
      btrfs: avoid memory allocation in split_item()
      btrfs: tree-checker: validate num_stripes for partially remapped chunk
      btrfs: tree-checker: ensure chunk stripes layout matches the profile
      btrfs: only create label sysfs file after everything is fine
      btrfs: refresh space info after undoing a failed device shrink

Shang En Sim (1):
      btrfs: pin folios before dropping the last extent buffer reference

Shao Mingyin (4):
      btrfs: defrag: set the compression incompat flags with a compression level
      btrfs: return a NUL-terminated label from FS_IOC_GETFSLABEL
      btrfs: fix swapped PEEK_FIRST and PEEK_LAST of subvolume sync wait
      btrfs: return success when the waited subvolume is gone

Siddharth Mishra (1):
      btrfs: tree-checker: validate qgroup status item

Tao Cui (1):
      btrfs: allow idmapped DEFRAG ioctls

Vlad Poenaru (2):
      btrfs: fix bytes_may_use underflow after a failed tree block allocation
      btrfs: pass the extent map to btrfs_submit_compressed_read()

Weidong Wang (1):
      btrfs: send: only skip the exact security.capability xattr name

guolingxing (1):
      btrfs: report writeback errors on initial COW allocation failure

 fs/btrfs/Kconfig                  |   2 -
 fs/btrfs/accessors.h              |   4 +-
 fs/btrfs/backref.c                |  14 +-
 fs/btrfs/backref.h                |   3 +-
 fs/btrfs/bio.c                    | 165 +++-------------
 fs/btrfs/block-group.c            | 118 +++++------
 fs/btrfs/block-group.h            |   3 +
 fs/btrfs/btrfs_inode.h            |  39 ++--
 fs/btrfs/compression.c            |  20 +-
 fs/btrfs/compression.h            |   3 +-
 fs/btrfs/ctree.c                  | 150 ++++++++++----
 fs/btrfs/ctree.h                  |   2 -
 fs/btrfs/defrag.c                 |  19 +-
 fs/btrfs/delayed-inode.c          |   2 +-
 fs/btrfs/dev-replace.c            |  40 ++--
 fs/btrfs/dir-item.c               |   4 +-
 fs/btrfs/direct-io.c              |  92 ++++++++-
 fs/btrfs/disk-io.c                | 146 +++++++-------
 fs/btrfs/disk-io.h                |   3 +-
 fs/btrfs/extent-io-tree.c         |  22 ++-
 fs/btrfs/extent-tree.c            | 110 +++++++++--
 fs/btrfs/extent-tree.h            |   8 +
 fs/btrfs/extent_io.c              | 180 ++++++++++-------
 fs/btrfs/file-item.c              |  15 +-
 fs/btrfs/file-item.h              |   2 +-
 fs/btrfs/file.c                   | 152 ++++++++++----
 fs/btrfs/file.h                   |   2 +
 fs/btrfs/free-space-cache.c       |  41 +++-
 fs/btrfs/free-space-tree.c        |   6 +-
 fs/btrfs/fs.h                     |  22 +--
 fs/btrfs/inode.c                  | 139 +++++++++----
 fs/btrfs/ioctl.c                  | 147 ++++++++++----
 fs/btrfs/lzo.c                    |  16 +-
 fs/btrfs/messages.c               |   5 +-
 fs/btrfs/ordered-data.c           |  76 +++----
 fs/btrfs/qgroup.c                 |  51 +++--
 fs/btrfs/raid-stripe-tree.c       |   6 +-
 fs/btrfs/raid56.c                 | 277 +++++++++++---------------
 fs/btrfs/raid56.h                 |  10 +-
 fs/btrfs/reflink.c                | 232 +++++++++++-----------
 fs/btrfs/relocation.c             |  38 +++-
 fs/btrfs/scrub.c                  | 279 +++++++++++++++++---------
 fs/btrfs/send.c                   |   3 +-
 fs/btrfs/space-info.c             |  10 +-
 fs/btrfs/space-info.h             |  11 +-
 fs/btrfs/super.c                  |  34 +++-
 fs/btrfs/sysfs.c                  |  48 +++--
 fs/btrfs/sysfs.h                  |   3 +
 fs/btrfs/tests/extent-map-tests.c |   2 +-
 fs/btrfs/transaction.c            |   1 +
 fs/btrfs/tree-checker.c           | 121 +++++++++++-
 fs/btrfs/tree-log.c               | 285 +++++++++++++++-----------
 fs/btrfs/verity.c                 |  45 +++--
 fs/btrfs/volumes.c                | 406 +++++++++++++++++++++++++-------------
 fs/btrfs/volumes.h                |  26 +--
 fs/btrfs/xattr.c                  |   4 +-
 fs/btrfs/zlib.c                   |   6 +-
 fs/btrfs/zoned.c                  | 250 +++++++++++++++--------
 fs/btrfs/zoned.h                  |  15 +-
 fs/btrfs/zstd.c                   |  51 ++---
 include/trace/events/btrfs.h      |  33 ++++
 include/uapi/linux/btrfs.h        |  10 +
 62 files changed, 2492 insertions(+), 1537 deletions(-)
