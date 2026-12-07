Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615914;
	b=sjFMH/eG67e1PSPa+R3wQhJeGlm6z50ooMr6XjoV7BnsjJoMDWRECxHvPGge/ShMy1Em
	 LBWmYwkHyNZU+JOQj/pOm9Wlo2Fk2bTBQxbTLFSSthkUDBQ+viY7D86XzeDwLSAtv0ii9
	 kN4opFy2+AolPDqm6AEeoEM8i6m4C9w+sAccRJdmmITs6Ir2eVPGu4/BQAMjtkkE66KjW
	 j6c5jTFP+FQCjOU4wiCg8+jfAmVbshwz6Ag9D3+oTjUPJyn/ZaKK/d8+77vTyaAWrXQ+Y
	 TuaXhiaIAuHZIxSw+kZypq441yqY/sw2HqTsJWSRBCl+nmNSxlnOLkxjyiGT5U+wqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615914;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=eL3U0H6PL0Y0gJ9uAoHSOA89hRB5kFo7Tlj3xN/UA6w=;
	b=eLT7ETx3JZPaGM9UYmMc91PuWBZ3w6odHbM8EZN8/hoIKxEvE31pqcyGvCBj5XG8197N
	 eiNcyaDAuNwgtW9jLcSKBGPjirpz/3485UjC6RAm4EwlgevaSDJIa18wOB6pf56kAM7/6
	 bZrZU2JibCxro6FMNMwnfRsvnAfLuUav6KxDShHt7dBPNYGcXmm8t+YoZ1O9eSJUU/+67
	 nCu70OJOjNLKUkfjhPibDh46uvhTfGk9bzkgoLQj9Xo3iN4vouEjqLHYaEFn5MUsZblVL
	 nrZb0mqpBCKQP69vgDzRRVlr/AR/2UjbF0KHpWbHyFVagXXzZs7i4JZB2V68JhqbkiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mxE2S6Nt;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8EC606A31D;
	Mon,  7 Dec 2026 03:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mxE2S6Nt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796615913; x=1828151913;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=eL3U0H6PL0Y0gJ9uAoHSOA89hRB5kFo7Tlj3xN/UA6w=;
  b=mxE2S6NtVv7Xul35bccQVzi5uHe7uqRubC0ploIIquZ11u2fqrXKgyPG
   m+Hz6BS/KPGbl3uzERAWZQG58y8skEweKL2a08c7x/bEN8mBhdMPU1rrX
   1Pi0mAO/hf4G8HqrapKRx1Q46PzZAhPAb+ZuIPkuZXFR87nN8o9ovn8Zp
   aCUHWkWgKESNrrGNKFYljlk/LY54ZZ4bKv7uIYH72m2IhvaNcOH4dMlas
   psYfbxpO9qQ5fCh1LMFPceGyA+uL70kq0pjOnKl2K9i6X08ujVltE6U2r
   NkGJefLh1PcPByRSgIN8+07LokXKlIHkDhGn67056zJ/egAlz16p295cM
   w==;
X-CSE-ConnectionGUID: x6g3iUn6QF6fr53UHlrU4Q==
X-CSE-MsgGUID: QAjToykFTu+EdHT3Cr37LQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5534759"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5534759"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 19:58:32 -0800
X-CSE-ConnectionGUID: m4ghVzOYRNi+6+JIPCnO3A==
X-CSE-MsgGUID: 86FDCLZcSq+AFdZ1VfV7IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16586669"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 19:58:24 -0800
Date: Mon, 7 Dec 2026 11:58:21 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Ismael Luceno <ismael@iodev.co.uk>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-btrfs@vger.kernel.org,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Ismael Luceno <ismael@iodev.co.uk>, linux-kernel@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>, Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>, yi1.lai@intel.com
Subject: Re: [PATCH 3/6] btrfs: relocate only referenced bytes of a data
 extent
Message-ID: <202612070927.7f357f35-lkp@intel.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129133125.3293-4-ismael@iodev.co.uk>


Hello,

kernel test robot noticed "BUG:KASAN:slab-out-of-bounds_in__bitmap_set" on:

commit: 1761db31cfa7c07e0d8f00477a2b03c66e1a3986 ("[PATCH 3/6] btrfs: relocate only referenced bytes of a data extent")
url: https://github.com/intel-lab-lkp/linux/commits/Ismael-Luceno/btrfs-add-prealloc-helper-for-sharing-one-allocation/20261129-143114
base: https://git.kernel.org/cgit/linux/kernel/git/kdave/linux.git for-next patch link: https://lore.kernel.org/all/20261129133125.3293-4-ismael@iodev.co.uk/
patch subject: [PATCH 3/6] btrfs: relocate only referenced bytes of a data extent

in testcase: xfstests
version: xfstests-x86_64-d07dca72-1_20261110
with following parameters:

	disk: 6HDD
	fs: btrfs
	test: btrfs-group-19


config: x86_64-rhel-9.4-func
compiler: gcc-14
test machine: 8 threads 1 sockets Intel(R) Core(TM) i7-4770 CPU @ 3.40GHz (Haswell) with 8G memory

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612070927.7f357f35-lkp@intel.com


[  193.307807][ T7390] ==================================================================
[  193.307822][ T7390] BUG: KASAN: slab-out-of-bounds in __bitmap_set+0xfe/0x130
[  193.307832][ T7390] Read of size 8 at addr ffff88810f793650 by task btrfs/7390
[  193.307837][ T7390]
[  193.307843][ T7390] CPU: 2 UID: 0 PID: 7390 Comm: btrfs Tainted: G S                  7.4.0-rc4+ #1 PREEMPTLAZY
[  193.307848][ T7390] Tainted: [S]=CPU_OUT_OF_SPEC
[  193.307849][ T7390] Hardware name: Dell Inc. OptiPlex 9020/0DNKMN, BIOS A05 12/05/2013
[  193.307851][ T7390] Call Trace:
[  193.307853][ T7390]  <TASK>
[  193.307855][ T7390]  dump_stack_lvl+0x47/0x70
[  193.307861][ T7390]  print_address_description+0x70/0x300
[  193.307867][ T7390]  ? __bitmap_set+0xfe/0x130
[  193.307869][ T7390]  print_report+0x106/0x1f4
[  193.307873][ T7390]  ? __virt_addr_valid+0xc4/0x230
[  193.307877][ T7390]  ? __bitmap_set+0xfe/0x130
[  193.307879][ T7390]  kasan_report+0xb5/0xf0
[  193.307883][ T7390]  ? __bitmap_set+0xfe/0x130
[  193.307886][ T7390]  __bitmap_set+0xfe/0x130
[  193.307889][ T7390]  btrfs_subpage_set_dirty+0x354/0x5f0 [btrfs]
[  193.308007][ T7390]  relocate_one_folio+0x7e1/0xfb0 [btrfs]
[  193.308103][ T7390]  ? __pfx_relocate_one_folio+0x10/0x10 [btrfs]
[  193.308198][ T7390]  ? setup_relocation_extent_mapping+0x2a5/0x3f0 [btrfs]
[  193.308292][ T7390]  ? __kmalloc_cache_noprof+0x16a/0x3f0
[  193.308298][ T7390]  ? relocate_file_extent_cluster+0x1a8/0x370 [btrfs]
[  193.308392][ T7390]  relocate_file_extent_cluster+0x25a/0x370 [btrfs]
[  193.308486][ T7390]  ? __pfx_relocate_file_extent_cluster+0x10/0x10 [btrfs]
[  193.308580][ T7390]  relocate_data_extent+0x4af/0x10b0 [btrfs]
[  193.308674][ T7390]  ? __pfx_btrfs_balance_delayed_items+0x10/0x10 [btrfs]
[  193.308767][ T7390]  ? __pfx_relocate_data_extent+0x10/0x10 [btrfs]
[  193.308861][ T7390]  ? kmem_cache_free+0xfb/0x430
[  193.308866][ T7390]  relocate_block_group+0xb15/0xff0 [btrfs]
[  193.308960][ T7390]  ? __pfx_relocate_block_group+0x10/0x10 [btrfs]
[  193.309053][ T7390]  ? btrfs_wait_ordered_roots+0x52d/0x730 [btrfs]
[  193.309147][ T7390]  ? mutex_lock+0x7a/0xf0
[  193.309150][ T7390]  ? __pfx_mutex_lock+0x10/0x10
[  193.309153][ T7390]  do_nonremap_reloc+0xa8/0x3f0 [btrfs]
[  193.309248][ T7390]  btrfs_relocate_block_group+0x707/0x9f0 [btrfs]
[  193.309341][ T7390]  ? __pfx_btrfs_relocate_block_group+0x10/0x10 [btrfs]
[  193.309435][ T7390]  ? _raw_spin_lock+0x81/0xf0
[  193.309439][ T7390]  ? __pfx__raw_spin_lock+0x10/0x10
[  193.309442][ T7390]  ? _raw_read_unlock+0x13/0x70
[  193.309445][ T7390]  btrfs_relocate_chunk+0xc8/0x530 [btrfs]
[  193.309540][ T7390]  __btrfs_balance+0x50b/0xeb0 [btrfs]
[  193.309635][ T7390]  ? __pfx___btrfs_balance+0x10/0x10 [btrfs]
[  193.309729][ T7390]  ? __mutex_unlock_slowpath+0x530/0x530
[  193.309732][ T7390]  ? __pfx_mutex_unlock+0x10/0x10
[  193.309734][ T7390]  ? __pfx__raw_spin_lock+0x10/0x10
[  193.309737][ T7390]  btrfs_balance+0xd1a/0x1c30 [btrfs]
[  193.309832][ T7390]  btrfs_ioctl_balance+0x29c/0x570 [btrfs]
[  193.309927][ T7390]  btrfs_ioctl+0x11d1/0x18b0 [btrfs]
[  193.310021][ T7390]  ? kmem_cache_free+0x25d/0x430
[  193.310025][ T7390]  ? __pfx_btrfs_ioctl+0x10/0x10 [btrfs]
[  193.310119][ T7390]  ? fput_close_sync+0xd8/0x1b0
[  193.310123][ T7390]  ? __pfx_fput_close_sync+0x10/0x10
[  193.310125][ T7390]  ? file_close_fd_locked+0x174/0x2b0
[  193.310130][ T7390]  __x64_sys_ioctl+0x135/0x1f0
[  193.310134][ T7390]  do_syscall_64+0xbc/0x4b0
[  193.310138][ T7390]  ? handle_mm_fault+0x374/0x630
[  193.310142][ T7390]  ? do_user_addr_fault+0x876/0xe30
[  193.310147][ T7390]  ? do_syscall_64+0x31/0x4b0
[  193.310149][ T7390]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[  193.310152][ T7390] RIP: 0033:0x7f9ff316965b
[  193.310156][ T7390] Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
[  193.310158][ T7390] RSP: 002b:00007ffe8e038c00 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
[  193.310162][ T7390] RAX: ffffffffffffffda RBX: 0000000000000004 RCX: 00007f9ff316965b
[  193.310164][ T7390] RDX: 00007ffe8e038cf8 RSI: 00000000c4009420 RDI: 0000000000000004
[  193.310166][ T7390] RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
[  193.310167][ T7390] R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffe8e038cf8
[  193.310169][ T7390] R13: 0000000000000000 R14: 00007ffe8e03a5cf R15: 0000000000000003
[  193.310172][ T7390]  </TASK>
[  193.310173][ T7390]
[  193.310307][ T7390] Allocated by task 7390:
[  193.310311][ T7390]  kasan_save_stack+0x1e/0x70
[  193.310317][ T7390]  kasan_save_track+0x10/0x70
[  193.310321][ T7390]  __kasan_kmalloc+0x8b/0xb0
[  193.310325][ T7390]  __kmalloc_noprof+0x1cf/0x570
[  193.310330][ T7390]  btrfs_alloc_folio_state+0x81/0x1b0 [btrfs]
[  193.310423][ T7390]  btrfs_attach_folio_state+0x10b/0x270 [btrfs]
[  193.310515][ T7390]  btrfs_do_readpage+0x269/0x1bf0 [btrfs]
[  193.310611][ T7390]  btrfs_readahead+0x418/0x670 [btrfs]
[  193.310708][ T7390]  read_pages+0x17d/0x970
[  193.310713][ T7390]  page_cache_ra_order+0x55d/0xab0
[  193.310717][ T7390]  relocate_one_folio+0x9f3/0xfb0 [btrfs]
[  193.310815][ T7390]  relocate_file_extent_cluster+0x25a/0x370 [btrfs]
[  193.310912][ T7390]  relocate_data_extent+0x4af/0x10b0 [btrfs]
[  193.311009][ T7390]  relocate_block_group+0xb15/0xff0 [btrfs]
[  193.311109][ T7390]  do_nonremap_reloc+0xa8/0x3f0 [btrfs]
[  193.311211][ T7390]  btrfs_relocate_block_group+0x707/0x9f0 [btrfs]
[  193.311312][ T7390]  btrfs_relocate_chunk+0xc8/0x530 [btrfs]
[  193.311413][ T7390]  __btrfs_balance+0x50b/0xeb0 [btrfs]
[  193.311514][ T7390]  btrfs_balance+0xd1a/0x1c30 [btrfs]
[  193.311615][ T7390]  btrfs_ioctl_balance+0x29c/0x570 [btrfs]
[  193.311716][ T7390]  btrfs_ioctl+0x11d1/0x18b0 [btrfs]
[  193.311816][ T7390]  __x64_sys_ioctl+0x135/0x1f0
[  193.311821][ T7390]  do_syscall_64+0xbc/0x4b0
[  193.311826][ T7390]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[  193.311831][ T7390]
[  193.311834][ T7390] The buggy address belongs to the object at ffff88810f793640
[  193.311834][ T7390]  which belongs to the cache kmalloc-16 of size 16
[  193.311840][ T7390] The buggy address is located 0 bytes to the right of
[  193.311840][ T7390]  allocated 16-byte region [ffff88810f793640, ffff88810f793650)
[  193.311847][ T7390]
[  193.311850][ T7390] The buggy address belongs to the physical page:
[  193.311854][ T7390] page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x10f793
[  193.311860][ T7390] flags: 0x17ffffc0000000(node=0|zone=2|lastcpupid=0x1fffff)
[  193.311866][ T7390] page_type: f5(slab)
[  193.311872][ T7390] raw: 0017ffffc0000000 ffff88810c842640 dead000000000100 dead000000000122
[  193.311877][ T7390] raw: 0000000000000000 0000000000800080 00000000f5000000 0000000000000000
[  193.311882][ T7390] page dumped because: kasan: bad access detected
[  193.311885][ T7390]
[  193.311888][ T7390] Memory state around the buggy address:
[  193.311892][ T7390]  ffff88810f793500: 00 04 fc fc 00 05 fc fc 00 00 fc fc 00 00 fc fc
[  193.311897][ T7390]  ffff88810f793580: 00 07 fc fc 00 05 fc fc 00 00 fc fc fa fb fc fc
[  193.311901][ T7390] >ffff88810f793600: 00 00 fc fc 00 03 fc fc 00 00 fc fc fa fb fc fc
[  193.311905][ T7390]                                                  ^
[  193.311909][ T7390]  ffff88810f793680: 00 07 fc fc 00 04 fc fc fa fb fc fc 00 02 fc fc
[  193.311914][ T7390]  ffff88810f793700: 00 00 fc fc fa fb fc fc fa fb fc fc 00 03 fc fc
[  193.311918][ T7390] ==================================================================
[  193.311922][ T7390] Disabling lock debugging due to kernel taint
[  193.312479][ T7390] ------------[ cut here ]------------
[  193.312485][ T7390] WARNING: fs/btrfs/relocation.c:3165 at relocate_file_extent_cluster+0x2cc/0x370 [btrfs], CPU#2: btrfs/7390
[  194.023894][ T7390] Modules linked in: dm_mod binfmt_misc btrfs libblake2b raid6_pq intel_rapl_msr intel_rapl_common zstd_compress x86_pkg_temp_thermal intel_powerclamp xor coretemp snd_hda_codec_intelhdmi snd_hda_codec_hdmi kvm_intel snd_hda_codec_alc269 sd_mod snd_hda_codec_realtek_lib dell_wmi sg snd_hda_scodec_component dell_smbios kvm snd_hda_codec_generic dell_wmi_descriptor ahci sparse_keymap irqbypass i915 rapl rfkill libahci intel_cstate snd_hda_intel mei_wdt dcdbas i2c_i801 libata intel_gtt intel_uncore snd_hda_codec i2c_smbus lpc_ich drm_panel pcspkr drm_buddy snd_hda_core ttm snd_intel_dspcfg snd_intel_sdw_acpi snd_hwdep drm_display_helper snd_pcm cec snd_timer drm_client_lib mei_me snd drm_kms_helper mei soundcore video wmi fuse fsdev_dax drm
[  194.090728][ T7390] CPU: 2 UID: 0 PID: 7390 Comm: btrfs Tainted: G S  B               7.4.0-rc4+ #1 PREEMPTLAZY
[  194.100886][ T7390] Tainted: [S]=CPU_OUT_OF_SPEC, [B]=BAD_PAGE
[  194.106727][ T7390] Hardware name: Dell Inc. OptiPlex 9020/0DNKMN, BIOS A05 12/05/2013
[  194.114644][ T7390] RIP: 0010:relocate_file_extent_cluster+0x2cc/0x370 [btrfs]
[  194.122015][ T7390] Code: 44 24 58 41 39 86 38 15 00 00 75 1e 49 81 fc 00 f0 ff ff 0f 87 6b fe ff ff 4c 89 e7 e8 bd e5 7a bf e9 5e fe ff ff 89 c5 eb e2 <0f> 0b eb de 48 8b 7c 24 10 48 89 0c 24 e8 a2 28 84 bf 48 8b 0c 24
[  194.141446][ T7390] RSP: 0018:ffffc9000e017500 EFLAGS: 00010297
[  194.147377][ T7390] RAX: 000000000000000f RBX: 1ffff92001c02ea5 RCX: 0000000009a65000
[  194.155209][ T7390] RDX: 1ffff11041f0a2a7 RSI: 0000000000000008 RDI: ffff888216629bc0
[  194.163039][ T7390] RBP: 0000000000000000 R08: 0000000000000000 R09: ffffed1042cc5378
[  194.170870][ T7390] R10: ffff888216629bc7 R11: 0000000000000040 R12: ffff888181321340
[  194.178711][ T7390] R13: 0000000081d00000 R14: ffff88820f850000 R15: ffffed1041f0a026
[  194.186539][ T7390] FS:  00007f9ff304c940(0000) GS:ffff8882006a6000(0000) knlGS:0000000000000000
[  194.195324][ T7390] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  194.201769][ T7390] CR2: 00007ffe8e036fe8 CR3: 000000011279a006 CR4: 00000000001726f0
[  194.209598][ T7390] Call Trace:
[  194.212752][ T7390]  <TASK>
[  194.215561][ T7390]  ? __pfx_relocate_file_extent_cluster+0x10/0x10 [btrfs]
[  194.222644][ T7390]  relocate_data_extent+0x4af/0x10b0 [btrfs]
[  194.229637][ T7390]  ? __pfx_btrfs_balance_delayed_items+0x10/0x10 [btrfs]
[  194.236626][ T7390]  ? __pfx_relocate_data_extent+0x10/0x10 [btrfs]
[  194.244049][ T7390]  ? kmem_cache_free+0xfb/0x430
[  194.248766][ T7390]  relocate_block_group+0xb15/0xff0 [btrfs]
[  194.254636][ T7390]  ? __pfx_relocate_block_group+0x10/0x10 [btrfs]
[  194.261025][ T7390]  ? btrfs_wait_ordered_roots+0x52d/0x730 [btrfs]
[  194.267408][ T7390]  ? mutex_lock+0x7a/0xf0
[  194.271602][ T7390]  ? __pfx_mutex_lock+0x10/0x10
[  194.276319][ T7390]  do_nonremap_reloc+0xa8/0x3f0 [btrfs]
[  194.281821][ T7390]  btrfs_relocate_block_group+0x707/0x9f0 [btrfs]
[  194.288209][ T7390]  ? __pfx_btrfs_relocate_block_group+0x10/0x10 [btrfs]
[  194.295113][ T7390]  ? _raw_spin_lock+0x81/0xf0
[  194.299656][ T7390]  ? __pfx__raw_spin_lock+0x10/0x10
[  194.304715][ T7390]  ? _raw_read_unlock+0x13/0x70
[  194.309429][ T7390]  btrfs_relocate_chunk+0xc8/0x530 [btrfs]
[  194.315214][ T7390]  __btrfs_balance+0x50b/0xeb0 [btrfs]
[  194.320607][ T7390]  ? __pfx___btrfs_balance+0x10/0x10 [btrfs]
[  194.326563][ T7390]  ? __mutex_unlock_slowpath+0x530/0x530
[  194.332661][ T7390]  ? __pfx_mutex_unlock+0x10/0x10
[  194.337561][ T7390]  ? __pfx__raw_spin_lock+0x10/0x10
[  194.342616][ T7390]  btrfs_balance+0xd1a/0x1c30 [btrfs]
[  194.347966][ T7390]  btrfs_ioctl_balance+0x29c/0x570 [btrfs]
[  194.353746][ T7390]  btrfs_ioctl+0x11d1/0x18b0 [btrfs]
[  194.359005][ T7390]  ? kmem_cache_free+0x25d/0x430
[  194.363808][ T7390]  ? __pfx_btrfs_ioctl+0x10/0x10 [btrfs]
[  194.369415][ T7390]  ? fput_close_sync+0xd8/0x1b0
[  194.374128][ T7390]  ? __pfx_fput_close_sync+0x10/0x10
[  194.379275][ T7390]  ? file_close_fd_locked+0x174/0x2b0
[  194.384517][ T7390]  __x64_sys_ioctl+0x135/0x1f0
[  194.389136][ T7390]  do_syscall_64+0xbc/0x4b0
[  194.393512][ T7390]  ? handle_mm_fault+0x374/0x630
[  194.398312][ T7390]  ? do_user_addr_fault+0x876/0xe30
[  194.403371][ T7390]  ? do_syscall_64+0x31/0x4b0
[  194.407914][ T7390]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[  194.413669][ T7390] RIP: 0033:0x7f9ff316965b
[  194.417951][ T7390] Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
[  194.437410][ T7390] RSP: 002b:00007ffe8e038c00 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
[  194.445662][ T7390] RAX: ffffffffffffffda RBX: 0000000000000004 RCX: 00007f9ff316965b
[  194.453492][ T7390] RDX: 00007ffe8e038cf8 RSI: 00000000c4009420 RDI: 0000000000000004
[  194.461304][ T7390] RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
[  194.469134][ T7390] R10: 0000000000000000 R11: 0000000000000246 R12: 00007ffe8e038cf8
[  194.476966][ T7390] R13: 0000000000000000 R14: 00007ffe8e03a5cf R15: 0000000000000003
[  194.484800][ T7390]  </TASK>
[  194.487696][ T7390] ---[ end trace 0000000000000000 ]---
[  195.426770][ T4419] monitor[4419]: segfault at 4166 ip 0000000000004166 sp 00007fff6ba01bc8 error 14 likely on CPU 0 (core 0, socket 0)
[  195.426795][
** replaying previous printk message **
[  195.426795][ T4419] Code: Unable to access opcode bytes at 0x413c.
[  195.440001][ T4455] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000001: 0000 [#1] SMP KASAN PTI
[  195.462614][ T4455] KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
[  195.470861][ T4455] CPU: 1 UID: 0 PID: 4455 Comm: gzip-meminfo Tainted: G S  B   W           7.4.0-rc4+ #1 PREEMPTLAZY
[  195.481628][ T4455] Tainted: [S]=CPU_OUT_OF_SPEC, [B]=BAD_PAGE, [W]=WARN
[  195.488317][ T4455] Hardware name: Dell Inc. OptiPlex 9020/0DNKMN, BIOS A05 12/05/2013
[  195.496215][ T4455] RIP: 0010:exit_task_stack_account+0x96/0x1b0
[  195.502212][ T4455] Code: 00 00 49 8b 5c 24 20 4c 01 f3 48 89 d8 48 c1 e8 03 42 80 3c 38 00 0f 85 f9 00 00 00 48 8b 1b 48 8d 7b 08 48 89 f8 48 c1 e8 03 <42> 80 3c 38 00 0f 85 d6 00 00 00 48 8b 43 08 48 89 df be 25 00 00
[  195.521632][ T4455] RSP: 0018:ffffc90002237a10 EFLAGS: 00010202
[  195.527542][ T4455] RAX: 0000000000000001 RBX: 0000000000000000 RCX: ffffffff8474b0d1
[  195.535354][ T4455] RDX: 1ffff11021f3c623 RSI: 0000000000000004 RDI: 0000000000000008
[  195.543166][ T4455] RBP: ffffed10427271b4 R08: 0000000000000001 R09: fffff52000446f3c
[  195.550977][ T4455] R10: 0000000000000003 R11: ffff88810d0d4b50 R12: ffff888213938d80
[  195.558789][ T4455] R13: ffff88810f9e1bc0 R14: 0000000000000000 R15: dffffc0000000000
[  195.566603][ T4455] FS:  0000000000000000(0000) GS:ffff888200626000(0000) knlGS:0000000000000000
[  195.575367][ T4455] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[  195.581793][ T4455] CR2: 000055c4fcaed000 CR3: 000000021b470004 CR4: 00000000001726f0
[  195.589604][ T4455] Call Trace:
[  195.592738][ T4455]  <TASK>
[  195.595534][ T4455]  do_exit+0x6fa/0xbf0
[  195.599449][ T4455]  ? __pfx_do_exit+0x10/0x10
[  195.603882][ T4455]  ? _raw_spin_lock_irq+0x82/0xf0
[  195.608749][ T4455]  ? __pfx_zap_other_threads+0x10/0x10
[  195.614051][ T4455]  ? __pfx_slab_free_after_rcu_debug+0x10/0x10
[  195.620044][ T4455]  ? fput_close_sync+0xd8/0x1b0
[  195.624739][ T4455]  do_group_exit+0xac/0x230
[  195.629085][ T4455]  __x64_sys_exit_group+0x3a/0x70
[  195.633952][ T4455]  x64_sys_call+0x1567/0x1570
[  195.638488][ T4455]  do_syscall_64+0xbc/0x4b0
[  195.642837][ T4455]  ? fput_close_sync+0xd8/0x1b0
[  195.647537][ T4455]  ? kmem_cache_free+0x25d/0x430
[  195.652318][ T4455]  ? fput_close_sync+0xd8/0x1b0
[  195.657013][ T4455]  ? __pfx_fput_close_sync+0x10/0x10
[  195.662140][ T4455]  ? file_close_fd_locked+0x174/0x2b0
[  195.667357][ T4455]  ? __x64_sys_close+0x79/0xf0
[  195.671964][ T4455]  ? do_syscall_64+0xf4/0x4b0
[  195.676490][ T4455]  ? generic_exec_single+0x5b/0x370
[  195.681531][ T4455]  ? rcu_accelerate_cbs+0x174/0x1b0
[  195.686580][ T4455]  ? __pfx_rcu_accelerate_cbs+0x10/0x10
[  195.691972][ T4455]  ? _raw_spin_trylock+0xb1/0x130
[  195.696843][ T4455]  ? sched_clock+0xd/0x30
[  195.701019][ T4455]  ? sched_clock_cpu+0x68/0x530
[  195.705713][ T4455]  ? __pfx_sched_clock_cpu+0x10/0x10
[  195.710843][ T4455]  ? rcu_core+0x34c/0x830
[  195.713311][ T7390] BTRFS error (device sdb2): root -9 ino 257 folio 161611776 is dirty with an empty dirty bitmap
[  195.725336][ T4455]  ? __pfx_rcu_core+0x10/0x10
[  195.729859][ T4455]  ? update_rq_clock_task+0x1c2/0x670
[  195.735074][ T4455]  ? irqtime_account_irq+0x2f/0x1f0
[  195.740114][ T4455]  ? handle_softirqs+0x270/0x630
[  195.744895][ T4455]  ? __hrtimer_rearm_deferred+0x157/0x470
[  195.750455][ T4455]  ? do_syscall_64+0x31/0x4b0
[  195.754977][ T4455]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[  195.760713][ T4455] RIP: 0033:0x7f0273da3015
[  195.764975][ T4455] Code: Unable to access opcode bytes at 0x7f0273da2feb.
[  195.771832][ T4455] RSP: 002b:00007ffcaf19a028 EFLAGS: 00000206 ORIG_RAX: 00000000000000e7
[  195.780080][ T4455] RAX: ffffffffffffffda RBX: 00007f0273eacfe8 RCX: 00007f0273da3015
[  195.787892][ T4455] RDX: 00000000000000e7 RSI: ffffffffffffffa0 RDI: 0000000000000000
[  195.795703][ T4455] RBP: 0000000000000000 R08: 00007ffcaf199fc0 R09: 0000000000000000
[  195.803530][ T4455] R10: 00007ffcaf199ed0 R11: 0000000000000206 R12: 00007f0273eab680
[  195.811339][ T4455] R13: 00007f0273eceaa0 R14: 0000000000000001 R15: 00007f0273ead000
[  195.819152][ T4455]  </TASK>
[  195.822025][ T4455] Modules linked in: dm_mod binfmt_misc btrfs libblake2b raid6_pq intel_rapl_msr intel_rapl_common zstd_compress x86_pkg_temp_thermal intel_powerclamp xor coretemp snd_hda_codec_intelhdmi snd_hda_codec_hdmi kvm_intel snd_hda_codec_alc269 sd_mod snd_hda_codec_realtek_lib dell_wmi sg snd_hda_scodec_component dell_smbios kvm snd_hda_codec_generic dell_wmi_descriptor ahci sparse_keymap irqbypass i915 rapl rfkill libahci intel_cstate snd_hda_intel mei_wdt dcdbas i2c_i801 libata intel_gtt intel_uncore snd_hda_codec i2c_smbus lpc_ich drm_panel pcspkr drm_buddy snd_hda_core ttm snd_intel_dspcfg snd_intel_sdw_acpi snd_hwdep drm_display_helper snd_pcm cec snd_timer drm_client_lib mei_me snd drm_kms_helper mei soundcore video wmi fuse fsdev_dax drm
[  195.877390][ T7390] BTRFS info (device sdb2): balance: ended with status: -117
[  195.896050][ T4455] ---[ end trace 0000000000000000 ]---


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261207/202612070927.7f357f35-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

