Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477646;
	b=McbM6CVlG/zUBBliKVA/3TqRMdQTd2Y8UOfhuBgmwqJdSAsLv5sicBMXFkjjwwR/iSdC
	 k+ZaMWBPp42S9498/FaWSPKN30dnpnCLXLLBDYXCLs8IcwHsbTr7gVwfkryMlX3oMokW9
	 wY40F9pha+otJ7/+LTIisnjlo2FgbzY4HJ7S3seuZ4c1T1KXJBfTumUiD5hPvq9Hr/kUF
	 evN0qdQZd2chKN5BwvyVib4hBvnrogI8LnrUkUIrQ9fXDqL7DZ0ZWXf0hWYs4n8jMa2xd
	 ZenGWaAp0Z6ptogDoWE6Ba18LsRIbEbDAXAtzCa2FDB5OBBVquAjuT+7aqdhB4Rk3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477646;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=60hEqDzsQWFtreZjTGpN5kBYCf2B+qy8PCWFLPyBXCM=;
	b=2bBWpFhwDljrN1BfrCvZSE81CPBPInDVVj5hGq+HioVSN5TZ7QmXrjjC95hm6ZlnJP6h
	 qjAn/OfPZHo0zSJMv/oMUyyZgTT35oJhcEkmYmoNPv7kB3GklTolw91SQJUStKqaRBsCz
	 9rzPhFIavbnSBkn8e0HWRVq03XVRe2sIbh+fWehkYnoJVo9gflWHLRkU6bhdTypq410FZ
	 zP8X4ABZD/nBzsXi/U9Y7KzIA7vllKqfORnOdDPQLWcC7Ecd48EtWMK+/nAiOkD5FGfxA
	 TOjOXFnR+d1MbljGAHaic7b6gw3CkhH9yViK2uA6XvsC//kN1YtzrH8qsSqAYXeLtAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZD6XNK8U;
	arc=none smtp.remote-ip=91.218.175.9
Received: from mta0.migadu.com (out-9.mta0.migadu.com [91.218.175.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74EF606A331
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 03:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74EF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZD6XNK8U
X-Envelope-To: linux-btrfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=thsJncJw7lneGfWOfs56U3kW1BB/FrZ+ZUy2kJTlCNI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797477642; v=1; x=1798082442;
 b=ZD6XNK8UPDtpfq35QR3dGTKMldEu38VOOYVi3aJ/qJGwcJgIkb+D8pYcNVomEm8JYVn6qJZ1
 gW1Njl1Kq+Fo6QB8gFcEK3HRx5X0b285uE/mVvr5Il/v3Q01NOxKoS+HZIwad1uzetzs0CTg/1X
 loohg2vS4grIV7MXHrSWFKbA=
X-Envelope-To: linux-btrfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7b8aededb625457e;
	Thu, 17 Dec 2026 03:20:38 +0000
X-Mizu-Trace-ID: 7b8aededb625457e
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
Date: Thu, 17 Dec 2026 11:20:13 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>,
 Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>,
 Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>,
 Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org,
 linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev,
 linux-mips@vger.kernel.org,
 linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org,
 Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>,
 Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>,
 Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Zi Yan <ziy@nvidia.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 17, 2026, at 04:02, Zi Yan <ziy@nvidia.com> wrote:
>=20
> This series uses the PG_folio page flag (reserved by commit =
b26c65bedbff4

Hi Zi Yan,

I'd like to understand the semantics of the PG_folio page flag, both
currently and in the future.

Judging by its name, my impression is that it marks whether a page (or
a contiguous memory block) is part of a folio. I understand that's not
what it does today =E2=80=94 it seems more narrowly scoped. Is the =
intent that
it will become a general "this page belongs to a folio" marker in the
future, or will it remain a specialized flag for a specific subset of
folios?

> "mm/page-flags: remove PG_private") to identify pages belonging to
> non-hugetlb rmappable folios, and stops calling into rmap for =
user-mapped
> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>=20
> It is on top of mm-next-2026-12-16.
>=20
> It is almost the end of the year, but I would like to push this out, =
so
> that people are aware of the fundamental changes in MM.
>=20
> Happy New Year! :)
>=20
> Background and design
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> User-mapped driver/kernel pages have no anon_vma or page-cache mapping =
for
> reverse-mapping walks; calling into rmap only maintains mapcount,
> NR_FILE_MAPPED, and per-folio mlock state while preventing enforcing
> rmappable-folio invariants in rmap (see the TODO in
> __folio_rmap_sanity_checks() in the base tree).
>=20
> For ordinary buddy-allocated folios, PG_folio is set at allocation =
time in
> page_rmappable_folio() on every page of a non-hugetlb rmappable folio

This is really frustrating. HugeTLB is getting singled out for special
treatment again. I haven't looked deeply into the code implementation, =
so
I just wanted to ask: can't we really unify this?

Thanks,
Muchun

> before the folio is unfrozen, and cleared in __free_pages_prepare() =
before
> returning the pages to the buddy allocator. Restored memfd-LUO folios =
and
> ZONE_DEVICE folios (device-private/coherent, fsdax, devdax) set =
PG_folio
> in their respective initialization paths. Hugetlb folios keep their =
own
> rmap paths and do not set PG_folio.
>=20
> Setting PG_folio per page aligns with the per-page memdesc direction,
> where each page will carry its own type.
>=20
> Overview
> =3D=3D=3D=3D=3D=3D=3D=3D
>=20
> 1. Preparation (patches 1-12):
>   - Mark folios rmappable before unfreezing them in the folio =
allocators.
>   - Allocate or initialize folios directly in:
>       a) NOMMU ramfs (via alloc_folio_pages_exact()),
>       b) SquashFS bio reads,
>       c) KHO/memfd-LUO restored folios (standalone fix),
>       d) nouveau and test_hmm migration destinations,
>       e) Btrfs extent buffers, and
>       f) device-private order-0 callers (folding =
zone_device_page_init()
>          into zone_device_folio_init()).
>   - Allocate the huge zero folio and movable_ops migration =
destinations
>     without marking them rmappable.
>=20
> 2. Mark rmappable folios and remove PG_large_rmappable (patches =
13-18):
>   - Add PG_folio helpers and set PG_folio per-page in
>     page_rmappable_folio() and folio splitting.
>   - Set PG_folio on device-private/coherent, fsdax, and devdax pages,
>     introducing PGMAP_FOLIO-keyed shared vmemmap tail templates so
>     unmarked compound MEMORY_DEVICE_GENERIC users (e.g., mshv_vtl) =
keep
>     PG_folio clear on shared tails.
>   - Remove PG_large_rmappable, switching readers to
>     folio_test_rmappable().
>=20
> 3. Skip rmap for non-rmappable user-mapped pages and update docs
>   (patches 19-23):
>   - Add folio_maybe_mapped() and convert MIPS and SH aliasing D-cache
>     helpers (flushing the kernel alias in MIPS copy_user_highpage() on
>     aliasing caches when PG_dcache_dirty is clear for untracked =
non-zero
>     sources).
>   - Gate rmap add, dup, and remove on folio_test_rmappable() while
>     preserving refcounts, RSS, and dirty-PTE *force_flush; skip =
per-folio
>     mlock/munlock on non-rmappable pages; return false for
>     PM_MMAP_EXCLUSIVE; and fall back to PTEs in do_set_pmd().
>   - Document the procfs and pagemap behavior.
>=20
> 4. Add debug assertions (patches 24-26):
>   - Replace the __folio_rmap_sanity_checks() TODO with head and
>     first/last subpage PG_folio checks, and assert PG_folio (or =
hugetlb
>     where applicable) in folio_add_new_anon_rmap(),
>     folio_move_anon_rmap(), rmap_walk(), and rmap_walk_locked().
>   - Assert rmappability in __filemap_add_folio() (allowing hugetlb) =
and
>     shmem_add_to_page_cache().
>=20
> User-visible changes
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> Non-rmappable user-mapped pages keep refcounts, RSS =
(RssFile/RssShmem),
> and VMA-level mlock accounting (VM_LOCKED / mm->locked_vm), but no =
longer
> participate in rmap mapcount, NR_FILE_MAPPED, or per-folio =
mlock/munlock:
>=20
> - /proc/meminfo (Mapped), /proc/vmstat (nr_mapped), and memcg
>  file_mapped/mapped_file no longer include them.
> - /proc/PID/smaps and smaps_rollup: Rss is unchanged; shared =
non-rmappable
>  pages (such as [vdso]) are accounted as Private_* and contribute =
their
>  full (undivided) size to Pss.
> - /proc/kpagecount reports 0, /proc/kpageflags clears KPF_MMAP,
>  /proc/PID/pagemap clears bit 56 (PM_MMAP_EXCLUSIVE), and
>  /proc/PID/numa_maps omits them from mapmax=3D.
> - With CONFIG_TRANSPARENT_HUGEPAGE=3Dy, removing PG_large_rmappable =
causes
>  hwpoison-inject debugfs (hwpoison_filter()) to treat compound
>  fsdax/devdax folios as KPF_THP (/proc/kpageflags still skips
>  ZONE_DEVICE).
> - For some multiply-mapped driver pages, losing mapcount-based sharing
>  information can change move_pages() per-page status from -EACCES to
>  -EBUSY, cause mbind(MPOL_MF_STRICT | MPOL_MF_MOVE) to report -EIO =
when
>  migration is attempted and fails, and stop NUMA hinting from setting
>  TNF_SHARED where sharing depends on mapcount.
>=20
> THP allocation overhead
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> Non-atomic __SetPageFolio() marks every page of a folio at allocation
> time. The measurement ran in a VM (AMD Threadripper 3960X CPU, =
identical
> non-debug kernels without DEBUG_VM/KASAN/PAGE_OWNER/PAGE_TABLE_CHECK/
> LOCKDEP, pinned to CPU 0, median of 3 runs) comparing patch 1 (before
> PG_folio) against the full series:
>=20
>  Benchmark                         Base      Series       Delta
>  =
-------------------------------------------------------------------------
>  folio_alloc(o0)+put (500k)       71 ns       74 ns     +3 ns   =
(+4.2%)
>  folio_alloc(o4)+put (200k)      129 ns      171 ns    +42 ns  =
(+32.6%)
>  folio_alloc(o9)+put (100k)     1374 ns     2023 ns   +649 ns  =
(+47.2%)
>  batch128 o9 alloc (no zero)     467 ns     1120 ns   +653 ns =
(+139.8%)
>  batch128 o9 free  (no zero)    1108 ns     1104 ns     -4 ns   =
(-0.4%)
>  folio_alloc(o9|ZERO) hot       31.7 us     32.6 us   +0.9 us   =
(+2.8%)
>  batch128 o9 alloc (ZERO)      147.5 us    148.5 us   +1.0 us   =
(+0.7%)
>  userspace 2M THP fault        154.3 us    154.2 us   -0.1 us  =
(-0.06%)
>=20
> The 512-page __SetPageFolio() loop adds ~650 ns (~1.27 ns/page) per 2 =
MiB
> THP allocation (+47.2% for unzeroed alloc+free, +139.8% for isolated
> unzeroed batch alloc), with no measurable increase in free time since
> __free_pages_prepare() already touches every subpage. Against batched
> 2 MiB zeroing the increase is +0.7%, and userspace 2 MiB anonymous THP
> faults (512 MiB, 20 rounds) were essentially unchanged. Folding the
> marking into compound tail preparation (prep_compound_tail()) can be
> explored later if unzeroed large-folio allocation overhead becomes a
> concern.
>=20
> Testing
> =3D=3D=3D=3D=3D=3D=3D
>=20
> Runtime testing in a VM with CONFIG_DEBUG_VM=3Dy, =
CONFIG_DEBUG_VM_PGFLAGS=3Dy,
> CONFIG_PAGE_TABLE_CHECK=3Dy, page_table_check=3Don, and emulated =
devdax/fsdax
> NVDIMMs (0 dmesg warnings, BUGs, bad_page, print_bad_pte, or
> page_table_check errors):
>=20
> - mm selftests (0 failures): cow (770 pass, 8 xfail), gup_longterm (50
>  pass, GUP_TEST=3Dy), hmm-tests (38 pass, 40 device-coherent skipped =
with
>  test_hmm.ko), migration (6 pass), split_huge_page_test (19 pass, 43
>  skip), khugepaged (76 pass, 1 skip), uffd-unit-tests (111 pass, 11
>  skip), rmap (5 pass), mlock2-tests (15 pass), pagemap_ioctl (119 =
pass),
>  ksm_functional_tests (11 pass, PROC_MEM_ALWAYS_FORCE=3Dy), and =
hugetlb
>  selftests (hugetlb-mmap, hugetlb-mremap, hugetlb-madvise,
>  hugetlb_fault_after_madv, hugetlb-shm, hugetlb_madv_vs_map: 10 pass).
> - Non-rmappable user mappings and net: compound PACKET_RX_RING =
(order-4)
>  fork covering both 1-page and batched copy/zap paths, io_uring SQ/SQE
>  mmap + fork, fork + ptrace write (CoW) into vDSO, and KVM vCPU mmap +
>  mlock + fork (PM_MMAP_EXCLUSIVE =3D=3D 0 verified on all four =
original
>  non-rmappable mappings before CoW); psock_tpacket (V1/V2/V3 RX/TX),
>  tcp_mmap -z -i (1 GiB zerocopy loopback), and uprobes.
> - Filesystems and DAX: Btrfs remount metadata readback (256 MiB, 400
>  files, drop_caches + sha256sum), XFS fsdax (-o dax=3Dalways) mmap + =
fork +
>  ftruncate, devdax 1 GiB PUD-aligned mmap + fork, and a test module
>  verifying distinct shared vmemmap tail templates (PageFolio set vs.
>  clear) on the same ZONE_DEVICE node in both cold creation orders =
(order
>  9 marked->unmarked and order 7 unmarked->marked).
>=20
> Build testing:
> - x86-64: full bzImage with THP=3Dn + DEBUG_VM + HUGETLB + =
PAGE_TABLE_CHECK,
>  NUMA=3Dn (patch 1 and HEAD), and
>  DEBUG_VM/PAGE_MAPCOUNT/THP/HUGETLB/ZONE_DEVICE combinations.
> - Cross builds: riscv64 NOMMU (nommu_virt_defconfig + ramfs), =
MIPS32/64
>  Malta, PowerPC64 LE (radix/hash 4K/64K), arm64 (4K/64K), and x86-32.
>=20
> LLM use
> =3D=3D=3D=3D=3D=3D=3D
>=20
> LLMs were used to plan, review, and test the patchset.
>=20
> Note
> =3D=3D=3D
> The pages/folios restored via kho_restore_folio() in
> memfd_luo_retrieve_folio() are already refcounted and can be seen by =
PFN
> walkers, a separate fix is needed to prevent that by restoring =
pages/folios
> in frozen state.
>=20
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> ---
> Zi Yan (26):
>      mm: mark folios rmappable before unfreezing them
>      mm/page_alloc: add alloc_folio_pages_exact() for NOMMU
>      ramfs: use alloc_folio_pages_exact() in =
ramfs_nommu_expand_for_mapping()
>      squashfs: use folio_alloc() in squashfs_bio_read()
>      mm/memfd_luo: mark restored memfd folio rmappable
>      drm/nouveau: allocate folio instead of page when order is 0
>      lib/test_hmm: allocate folio instead of page when order is 0
>      btrfs: use btrfs_alloc_folio_array() for folio allocation
>      mm/zone_device: use zone_device_folio_init() for device private =
folios
>      mm/zone_device: convert zone_device_page_init() to =
zone_device_folio_init()
>      mm: stop allocating zero_folio with folio_alloc()
>      mm/compaction,migrate: do not mark movable_ops destination pages =
rmappable
>      mm: add PG_folio for rmappable folios except hugetlb
>      mm/zone_device: set PG_folio in zone_device_folio_init()
>      fs/dax: set PG_folio on a fsdax folio at its initialization
>      mm/vmemmap-optimization: support PG_folio on shared tail pages
>      mm/memremap, dax: set PG_folio on devdax pages
>      mm: remove PG_large_rmappable and its users
>      mm: add folio_maybe_mapped() helper
>      mips/mm: use folio_maybe_mapped() in aliasing D-cache helpers
>      sh/mm: use folio_maybe_mapped() in aliasing D-cache helpers
>      mm: skip rmap operations for non-rmappable folios/pages
>      docs/mm: document procfs and pagemap behavior for non-rmappable =
pages
>      mm/rmap: make sure only rmappable and hugetlb folios can enter =
rmap code
>      mm/filemap: __filemap_add_folio() only gets rmappable folios and =
hugetlb
>      mm/shmem: shmem_add_to_page_cache() only gets rmappable folios
>=20
> Documentation/admin-guide/mm/pagemap.rst  | 12 ++++++--
> Documentation/filesystems/proc.rst        | 13 ++++++--
> Documentation/mm/vmemmap-optimization.rst |  9 +++---
> arch/mips/mm/c-r4k.c                      |  2 +-
> arch/mips/mm/cache.c                      |  3 +-
> arch/mips/mm/init.c                       | 16 ++++++++--
> arch/powerpc/kvm/book3s_hv_uvmem.c        |  2 +-
> arch/sh/mm/cache-sh4.c                    |  2 +-
> arch/sh/mm/cache.c                        |  9 +++---
> drivers/dax/device.c                      | 16 ++++++++++
> drivers/gpu/drm/amd/amdkfd/kfd_migrate.c  |  2 +-
> drivers/gpu/drm/nouveau/nouveau_dmem.c    |  2 +-
> fs/btrfs/extent_io.c                      |  6 ++--
> fs/dax.c                                  | 16 +++++++++-
> fs/proc/page.c                            |  4 +--
> fs/proc/task_mmu.c                        |  3 ++
> fs/ramfs/file-nommu.c                     | 15 ++-------
> fs/squashfs/block.c                       |  8 +++--
> include/linux/gfp.h                       |  6 ++++
> include/linux/memremap.h                  | 25 +++++++++------
> include/linux/mm.h                        | 40 =
++++++++++++++++++++----
> include/linux/page-flags.h                | 27 +++++++++++++---
> include/linux/rmap.h                      | 16 +++-------
> include/linux/vmemmap-optimization.h      |  5 +--
> lib/test_hmm.c                            |  3 +-
> mm/compaction.c                           |  9 ++++--
> mm/filemap.c                              |  2 ++
> mm/huge_memory.c                          | 22 ++++++-------
> mm/hugetlb.c                              |  2 +-
> mm/internal.h                             | 33 ++++++++++++++++++--
> mm/memfd_luo.c                            |  1 +
> mm/memory.c                               | 24 ++++++++++-----
> mm/mempolicy.c                            |  9 +++---
> mm/memremap.c                             | 22 ++++++++-----
> mm/migrate.c                              |  9 +++++-
> mm/migrate_device.c                       |  1 -
> mm/mlock.c                                |  3 +-
> mm/mm_init.c                              | 11 +++++--
> mm/mm_init.h                              |  2 +-
> mm/page_alloc.c                           | 51 =
+++++++++++++++++++++++++++++--
> mm/rmap.c                                 | 10 ++++++
> mm/shmem.c                                |  1 +
> mm/sparse-vmemmap.c                       | 15 +++++++--
> mm/vmemmap-optimization.c                 | 24 ++++++++++-----
> 44 files changed, 379 insertions(+), 134 deletions(-)
> ---
> base-commit: f9da99da569df51c36eaadb488334009533e9858
> change-id: 20261011-add_pg_folio-256def804701
>=20
> Best regards,
> -- =20
> Yan, Zi
>=20

