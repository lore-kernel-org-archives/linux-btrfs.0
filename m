Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151545;
	b=NrjfJmWIQgtOeILjvfxI6HgQVZ7hDbQfYj+9K6dYDxt5U9UqhdF5aLg2Bstw5ht7TAZJ
	 9uRaigbMcArjPuk/TlM/XMNpohoJcbIgx9Tr5lC0YFKcYeEmr7nR5DJErVcZdUilDRuae
	 3hgjt7KY+3jQc3hVal59QzxGWbh6Zc0bVMQXCy1SMp6BV+vLwTDQkPfUouxRan1rEosd6
	 +SI6O/8UlthLRSAxBP/kvDiB6d3PoV/n8xa4e15WS6enXyEVP5Fg9zebkIHyIasBPRK2g
	 kkRhmEvckkTZ5FDsDYiNXVgeM7Q/o1GEXvx/ults2lD1YeE95T6r8bzFS27u/nJiEiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151545;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=CP3g6diOstTU4MBYzQDBSs4duneA/mNELEu5+KKfe4M=;
	b=FgkhCBLnOG0PfSOpSVyDA5NgJl2brIuA3zCpa0v7I3eCGrFTv9gaXaWIBAwuEjNnQhep
	 aT4W7idtpYuD2y7GZRe8zZR6K7kMFV6uKswKTW22pxfUFJWWi47UU5HFTybho8KfgByve
	 gY1oHlX/gdqOImsoIuMt5QznxmubNE6tQUl84IxwX3GAy1kVwdlRmZ0Cxpwkc5kUeZXPa
	 F1JwGCfGVerKGu5pckROp577w+rdqeEY5sz2hJkjauabDkRlnMCq5wV27ATv3wNJcQ+7Q
	 KbI57h85DDusUPydzsuIb5aq+CDUOrpQXzxS7XmgC8et+GE8QyyafHuFauVWi/TeH6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=oN+L6gid;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3E1606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 22:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=oN+L6gid
DKIM2-Signature:  i=1; m=1; t=1798151542;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:hBRCuP+Pgxhkp6JGx90alzU8pB7P
   Jdm+MJIKh3hW5B2DzzuIoN1C6yKul0ikiViJm2n/6xtkCRgGEwuS5PeOcCMc7I2Tm87cUoAQgwM
   8jmrLVPsW99U6SdCGlbfWBznGI0rbvAtgRq3lVL31qNZoUosYA0O32RoLXlZJMq0f3kzv9YGAVp
   qif4nGiybi7LB71QTiPlv+qnVr1CJb1A4Loc8YJEMqHpQgeeAtCVXDgT4icAAv8waQt9TfySUjQ
   j2Nahs5ok16UAvR2PyvwsqMnkJYDOm3GSAJY9hV+GRWlDVqFLMxj7tEd7HcvKPr072E6FPQzTXj
   b6RUzCtQyhRyBA==;
Message-Instance:  m=1;
 h=sha256:
   sKCPvYkBsZMCm62E2gwQMT8HLKuLE0rtQs1yihoWGA0=:
   9YHHfBnsGx8F2Np/jy8K7c4gDLHc6hp0p3/LashFHQE=,
  sha512:
   ZMoOeFZFOhtwOQP/eZGp/PHxMesPjmhSfs/iqzQIXoBsMPPTiC2JYnKe38xaxcPnsmgFq2udo8OVevc5BeEHnQ==:
   1bWbJnE5P2mHoDP0bq4awDNKzzC+rGJp4MCHquvNV3V5cgZqeSvznix36MFxaOlKKiaopzhc/MIdVR7vm8rl8Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798151537; x=1798756337; i=quwenruo.btrfs@gmx.com;
	bh=CP3g6diOstTU4MBYzQDBSs4duneA/mNELEu5+KKfe4M=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=oN+L6gid8Gz8TDUPIRQUNmPbE4Wft5g5mjzafm4oJIbYtgepPjfnu38fGrresk+A
	 p8GpHaxogeO9XAfzWH7/UpbpBd1mXpt2lgY1uNf3uX/CcTWhmePPxcuwjFd/5mFOG
	 J2oL5ctfdgEVDwQOfjGIYsq8bzrE1qlfaTif9wadp94o9tKXG1jSSpbmhBR0Z4BZj
	 M0hq3RNAoL5ABGcnOhAWetliYjFacFvnAyZHLmnw4c0XMvT7nndurbWJBsbyGziac
	 PYvqYfOaZNbMdFHrXsEGCqy7NCFO0eAcZW/KEecAk1Ch+4bjXbB9ayv7xkwlWWl91
	 ep6nVwxPBwCXIeB2Ow==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MRmfo-1xo6bC3pe6-00K7Ww; Thu, 24
 Dec 2026 23:32:17 +0100
Message-ID: <9ce49683-c655-4985-83f7-0a5297497e31@gmx.com>
Date: Fri, 25 Dec 2026 09:02:14 +1030
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] btrfs: fix use-after-free on data reloc inode after
 finishing relocation
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <e741f0c0627ae3f24975477c341523d2884109de.1798117742.git.fdmanana@suse.com>
 <5b6203ae928b15112a0ed761bfd94e0e77566780.1798118977.git.fdmanana@suse.com>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <5b6203ae928b15112a0ed761bfd94e0e77566780.1798118977.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:L8kb539G0THcviuBymt6YWl2Bysq9VlJBdHpqSzFhgk5XMRsSPE
 wxowCD53tQ4yxu0q/iYomcNxKe7wRQqlQLkYznvlsI23Sm1Ey9fQGK5THT+wG39svsWuslU
 tVgzWHofFhFJmCOsmIYmg6gacjM1tYcc9XFFRI2gXmroDB3SZR2ypxY4yNX/2rkjAxGVOWl
 vhEgVglMPpyLchs6ao0pg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Z6r5VDEF3TM=;mKso15k0+yswZ5R49B/eJO0YC3g
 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
 24VH3e



=E5=9C=A8 2026/12/25 00:00, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> Commit ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure
> with concurrent COW") added reference counting to struct reloc_control s=
o
> that concurrent COW paths (such as btrfs_reloc_cow_block()) can safely u=
se
> it after fs_info->reloc_ctl is unset. However, rc->data_inode is not tie=
d
> to rc->refs: btrfs_relocate_block_group() calls iput(rc->data_inode)
> unconditionally before put_reloc_control(rc) without waiting for existin=
g
> references on rc to be dropped.
>=20
> When a transaction aborts or an early error occurs during relocation,
> btrfs_commit_current_transaction() (or prepare_to_relocate()) can return
> while a concurrent btrfs-endio-write worker is still inside
> btrfs_reloc_cow_block() -> replace_file_extents() -> get_new_location().
> btrfs_relocate_block_group() then calls iput(rc->data_inode), evicting a=
nd
> RCU-freeing the orphan data relocation inode while get_new_location()
> still dereferences BTRFS_I(reloc_inode)->root, triggering a use-after-fr=
ee.
>=20
> We cannot call iput(rc->data_inode) directly from put_reloc_control(),
> since put_reloc_control() can be called from contexts holding extent
> buffer locks and transaction handles (such as btrfs_reloc_cow_block()),
> where evicting an orphan inode would deadlock. Instead, add a completion
> to struct reloc_control that is signaled when put_reloc_control() drops
> the final reference, and move the teardown (including iput(rc->data_inod=
e)
> and kfree(rc)) into a new destroy_reloc_control() helper called after
> put_reloc_control() in the two contexts that create a reloc_control
> structure: btrfs_relocate_block_group() and btrfs_recover_relocation().
> The teardown waits on the completion, after these two contexts removed
> the reloc_control structure from fs_info->reloc_ctl (by calling
> unset_reloc_control()) and the last reference was dropped.
>=20
> Syzbot reported this with the following traces from KASAN:
>=20
>    BUG: KASAN: slab-use-after-free in get_new_location fs/btrfs/relocati=
on.c:873 [inline]
>    BUG: KASAN: slab-use-after-free in replace_file_extents+0x871/0x15e0 =
fs/btrfs/relocation.c:1019
>    Read of size 8 at addr ffff8880471210a0 by task kworker/u4:0/13
>=20
>    CPU: 0 UID: 0 PID: 13 Comm: kworker/u4:0 Not tainted syzkaller #0 PRE=
EMPT(full)
>    Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debia=
n-1.16.3-2 04/01/2014
>    Workqueue: btrfs-endio-write btrfs_work_helper
>    Call Trace:
>     <TASK>
>     dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
>     print_address_description+0x55/0x1e0 mm/kasan/report.c:378
>     print_report+0x58/0x70 mm/kasan/report.c:482
>     kasan_report+0x117/0x150 mm/kasan/report.c:595
>     get_new_location fs/btrfs/relocation.c:873 [inline]
>     replace_file_extents+0x871/0x15e0 fs/btrfs/relocation.c:1019
>     btrfs_reloc_cow_block+0x504/0xe00 fs/btrfs/relocation.c:5914
>     btrfs_force_cow_block+0x9ea/0x1bf0 fs/btrfs/ctree.c:529
>     btrfs_cow_block+0x3f1/0xaf0 fs/btrfs/ctree.c:696
>     btrfs_search_slot+0xd6b/0x2d20 fs/btrfs/ctree.c:-1
>     btrfs_lookup_file_extent+0xe6/0x140 fs/btrfs/file-item.c:265
>     btrfs_drop_extents+0x444/0x29b0 fs/btrfs/file.c:170
>     insert_reserved_file_extent fs/btrfs/inode.c:3068 [inline]
>     insert_ordered_extent_file_extent fs/btrfs/inode.c:3168 [inline]
>     btrfs_finish_one_ordered+0x123b/0x2530 fs/btrfs/inode.c:3291
>     btrfs_work_helper+0x3a2/0xc50 fs/btrfs/async-thread.c:312
>     process_one_work kernel/workqueue.c:3512 [inline]
>     process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
>     worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
>     kthread+0x38b/0x480 kernel/kthread.c:436
>     ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
>     ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>     </TASK>
>=20
>    Allocated by task 5355:
>     kasan_save_stack mm/kasan/common.c:57 [inline]
>     kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
>     unpoison_slab_object mm/kasan/common.c:354 [inline]
>     __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
>     kasan_slab_alloc include/linux/kasan.h:257 [inline]
>     slab_post_alloc_hook mm/slub.c:4720 [inline]
>     slab_alloc_node mm/slub.c:5033 [inline]
>     kmem_cache_alloc_lru_noprof+0x29e/0x5f0 mm/slub.c:5066
>     btrfs_alloc_inode+0x58/0x370 fs/btrfs/inode.c:8028
>     alloc_inode+0x6a/0x1b0 fs/inode.c:338
>     iget5_locked_rcu+0x17f/0x220 fs/inode.c:1449
>     btrfs_iget_locked fs/btrfs/inode.c:5901 [inline]
>     btrfs_iget+0x12e/0x340 fs/btrfs/inode.c:5943
>     create_reloc_inode+0x455/0x790 fs/btrfs/relocation.c:3870
>     btrfs_relocate_block_group+0x44d/0xaf0 fs/btrfs/relocation.c:5523
>     btrfs_relocate_chunk+0x114/0x820 fs/btrfs/volumes.c:3771
>     __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4710
>     btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5097
>     btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3521
>     vfs_ioctl fs/ioctl.c:52 [inline]
>     __do_sys_ioctl fs/ioctl.c:598 [inline]
>     __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
>     do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>     do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>     entry_SYSCALL_64_after_hwframe+0x77/0x7f
>=20
>    Freed by task 13:
>     kasan_save_stack mm/kasan/common.c:57 [inline]
>     kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
>     kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
>     poison_slab_object mm/kasan/common.c:267 [inline]
>     __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
>     kasan_slab_free include/linux/kasan.h:239 [inline]
>     slab_free_hook mm/slub.c:2780 [inline]
>     slab_free mm/slub.c:6637 [inline]
>     kmem_cache_free+0x184/0x660 mm/slub.c:6764
>     rcu_do_batch kernel/rcu/tree.c:2650 [inline]
>     rcu_core+0x92e/0x1230 kernel/rcu/tree.c:2919
>     handle_softirqs+0x265/0x8d0 kernel/softirq.c:669
>     __do_softirq kernel/softirq.c:703 [inline]
>     invoke_softirq kernel/softirq.c:542 [inline]
>     __irq_exit_rcu+0xc6/0x220 kernel/softirq.c:786
>     irq_exit_rcu+0x9/0x30 kernel/softirq.c:809
>     instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [=
inline]
>     sysvec_apic_timer_interrupt+0xa6/0xc0 arch/x86/kernel/apic/apic.c:10=
62
>     asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idten=
try.h:674
>=20
>    Last potentially related work creation:
>     kasan_save_stack+0x3e/0x60 mm/kasan/common.c:57
>     __kasan_record_aux_stack+0xc5/0xe0 mm/kasan/generic.c:561
>     __call_rcu_common kernel/rcu/tree.c:3287 [inline]
>     call_rcu+0x86/0x300 kernel/rcu/tree.c:3395
>     destroy_inode fs/inode.c:392 [inline]
>     evict+0xa27/0xc20 fs/inode.c:853
>     btrfs_relocate_block_group+0x7b2/0xaf0 fs/btrfs/relocation.c:5564
>     btrfs_relocate_chunk+0x114/0x820 fs/btrfs/volumes.c:3771
>     __btrfs_balance+0x1b5f/0x29d0 fs/btrfs/volumes.c:4710
>     btrfs_balance+0xaa6/0x1180 fs/btrfs/volumes.c:5097
>     btrfs_ioctl_balance+0x3da/0x640 fs/btrfs/ioctl.c:3521
>     vfs_ioctl fs/ioctl.c:52 [inline]
>     __do_sys_ioctl fs/ioctl.c:598 [inline]
>     __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:584
>     do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>     do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
>     entry_SYSCALL_64_after_hwframe+0x77/0x7f
>=20
>    The buggy address belongs to the object at ffff8880471210a0
>     which belongs to the cache btrfs_inode of size 2000
>    The buggy address is located 0 bytes inside of
>     freed 2000-byte region [ffff8880471210a0, ffff888047121870)
>=20
>    The buggy address belongs to the physical page:
>    page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff8880=
471263c0 pfn:0x47120
>    head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount=
:0
>    memcg:ffff888047127cb1
>    flags: 0x4fff00000000240(workingset|head|node=3D1|zone=3D1|lastcpupid=
=3D0x7ff)
>    page_type: f5(slab)
>    raw: 04fff00000000240 ffff8880416c4a00 ffff8880416cdb88 ffff8880416cd=
b88
>    raw: ffff8880471263c0 00000002000f000c 00000000f5000000 ffff888047127=
cb1
>    head: 04fff00000000240 ffff8880416c4a00 ffff8880416cdb88 ffff8880416c=
db88
>    head: ffff8880471263c0 00000002000f000c 00000000f5000000 ffff88804712=
7cb1
>    head: 04fff00000000003 fffffffffffffe01 00000000ffffffff 00000000ffff=
ffff
>    head: ffffffffffffffff 0000000000000000 00000000ffffffff 000000000000=
0008
>    page dumped because: kasan: bad access detected
>    page_owner tracks the page as allocated
>    page last allocated via order 3, migratetype Reclaimable, gfp_mask 0x=
d20d0(__GFP_RECLAIMABLE|__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP=
_COMP|__GFP_NOMEMALLOC), pid 5355, tgid 5354 (syz.0.0), ts 87468169214
>     set_page_owner include/linux/page_owner.h:33 [inline]
>     post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
>     prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
>     get_page_from_freelist+0x22a1/0x22e0 mm/page_alloc.c:3963
>     __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5505
>     alloc_slab_page mm/slub.c:3384 [inline]
>     allocate_slab+0x7d/0x5e0 mm/slub.c:3499
>     new_slab mm/slub.c:3550 [inline]
>     refill_objects+0x2d5/0x350 mm/slub.c:7554
>     refill_sheaf mm/slub.c:2917 [inline]
>     __pcs_replace_empty_main+0x2c8/0x6c0 mm/slub.c:4811
>     alloc_from_pcs mm/slub.c:4887 [inline]
>     slab_alloc_node mm/slub.c:5021 [inline]
>     kmem_cache_alloc_lru_noprof+0x37e/0x5f0 mm/slub.c:5066
>     btrfs_alloc_inode+0x58/0x370 fs/btrfs/inode.c:8028
>     alloc_inode+0x6a/0x1b0 fs/inode.c:338
>     new_inode+0x1f/0x170 fs/inode.c:1192
>     btrfs_init_btree_inode fs/btrfs/disk-io.c:2003 [inline]
>     open_ctree+0x5e3/0x4140 fs/btrfs/disk-io.c:3462
>     btrfs_fill_super fs/btrfs/super.c:971 [inline]
>     btrfs_get_tree_super fs/btrfs/super.c:1956 [inline]
>     btrfs_get_tree_subvol fs/btrfs/super.c:2099 [inline]
>     btrfs_get_tree+0x10cf/0x1a00 fs/btrfs/super.c:2133
>     vfs_get_tree+0x92/0x2a0 fs/super.c:1881
>     fc_mount fs/namespace.c:1282 [inline]
>     do_new_mount_fc fs/namespace.c:3941 [inline]
>     do_new_mount+0x325/0xb00 fs/namespace.c:4017
>     do_mount fs/namespace.c:4381 [inline]
>     __do_sys_mount fs/namespace.c:4608 [inline]
>     __se_sys_mount+0x31d/0x420 fs/namespace.c:4585
>    page_owner free stack trace missing
>=20
>    Memory state around the buggy address:
>     ffff888047120f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>     ffff888047121000: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>    >ffff888047121080: fc fc fc fc fa fb fb fb fb fb fb fb fb fb fb fb
>                                 ^
>     ffff888047121100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>     ffff888047121180: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>=20
> Reported-by: syzbot+c435d32981ccbda358da@syzkaller.appspotmail.com
> Link: https://lore.kernel.org/linux-btrfs/6b29e5fb.7cdf59f4.3936dd.0001.=
GAE@google.com/
> Fixes: ae2eb64bfd97 ("btrfs: fix use-after-free after relocation failure=
 with concurrent COW")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>=20
> V2: Updated stale comment in merge_reloc_roots() (pointed by Sashiko).
>=20
>   fs/btrfs/relocation.c | 47 ++++++++++++++++++++++++++++---------------
>   1 file changed, 31 insertions(+), 16 deletions(-)
>=20
> diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
> index 4f8deaeab321..466402801814 100644
> --- a/fs/btrfs/relocation.c
> +++ b/fs/btrfs/relocation.c
> @@ -180,6 +180,7 @@ struct reloc_control {
>   	bool found_file_extent;
>  =20
>   	refcount_t refs;
> +	struct completion reloc_done;
>   };
>  =20
>   static struct reloc_control *get_reloc_control(struct btrfs_fs_info *f=
s_info)
> @@ -212,22 +213,32 @@ static noinline_for_stack void free_reloc_roots(st=
ruct list_head *list)
>   static void put_reloc_control(struct reloc_control *rc)
>   {
>   	if (refcount_dec_and_test(&rc->refs)) {
> -		struct mapping_node *node, *tmp;
> -
>   		if (rc->extent_root)
>   			ASSERT(rc->extent_root->fs_info->reloc_ctl !=3D rc);
> +		complete(&rc->reloc_done);
> +	}
> +}
> +
> +static void destroy_reloc_control(struct reloc_control *rc)
> +{
> +	struct mapping_node *node, *tmp;
> +
> +	wait_for_completion(&rc->reloc_done);
> +	ASSERT(refcount_read(&rc->refs) =3D=3D 0);
>  =20
> -		free_reloc_roots(&rc->reloc_roots);
> -		rbtree_postorder_for_each_entry_safe(node, tmp,
> -						     &rc->reloc_root_tree.rb_root,
> -						     rb_node)
> -			kfree(node);
> +	free_reloc_roots(&rc->reloc_roots);
> +	rbtree_postorder_for_each_entry_safe(node, tmp,
> +					     &rc->reloc_root_tree.rb_root,
> +					     rb_node)
> +		kfree(node);
>  =20
> -		if (rc->block_group)
> -			btrfs_put_block_group(rc->block_group);
> +	if (rc->block_group)
> +		btrfs_put_block_group(rc->block_group);
>  =20
> -		kfree(rc);
> -	}
> +	if (rc->data_inode)
> +		iput(rc->data_inode);
> +
> +	kfree(rc);
>   }
>  =20
>   /* Helper to delete the 'address of tree root -> reloc tree' mapping. =
*/
> @@ -2033,7 +2044,7 @@ static noinline_for_stack int merge_reloc_roots(st=
ruct reloc_control *rc)
>   	 * do the reloc_dirty_list afterwards.  Meanwhile the root->reloc_roo=
t
>   	 * will be cleaned up on unmount.
>   	 *
> -	 * The remaining nodes will be cleaned up by put_reloc_control().
> +	 * The remaining nodes will be cleaned up by destroy_reloc_control().
>   	 */
>   	return ret;
>   }
> @@ -3958,6 +3969,7 @@ static struct reloc_control *alloc_reloc_control(s=
truct btrfs_fs_info *fs_info)
>   	spin_lock_init(&rc->reloc_root_tree.lock);
>   	btrfs_extent_io_tree_init(fs_info, &rc->processed_blocks, IO_TREE_REL=
OC_BLOCKS);
>   	refcount_set(&rc->refs, 1);
> +	init_completion(&rc->reloc_done);
>  =20
>   	return rc;
>   }
> @@ -5504,7 +5516,7 @@ int btrfs_relocate_block_group(struct btrfs_fs_inf=
o *fs_info, u64 group_start,
>   	}
>  =20
>   	rc->extent_root =3D extent_root;
> -	/* Block group ref now owned by rc, put_reloc_control() will drop it. =
*/
> +	/* Block group ref now owned by rc, destroy_reloc_control() will drop =
it. */
>   	rc->block_group =3D bg;
>  =20
>   	ret =3D reloc_chunk_start(fs_info);
> @@ -5580,12 +5592,14 @@ int btrfs_relocate_block_group(struct btrfs_fs_i=
nfo *fs_info, u64 group_start,
>   		clear_bit(BLOCK_GROUP_FLAG_RELOCATING, &rc->block_group->runtime_fla=
gs);
>   	if (ret && bg_is_ro)
>   		btrfs_dec_block_group_ro(rc->block_group);
> -	if (!btrfs_fs_incompat(fs_info, REMAP_TREE))
> -		iput(rc->data_inode);
>   	btrfs_free_path(path);
> +	put_reloc_control(rc);
> +	destroy_reloc_control(rc);
>   	reloc_chunk_end(fs_info);
> +	return ret;
>   out_put_rc:
>   	put_reloc_control(rc);
> +	destroy_reloc_control(rc);
>   	return ret;
>   }
>  =20
> @@ -5723,7 +5737,7 @@ int btrfs_recover_relocation(struct btrfs_fs_info =
*fs_info)
>   	if (unlikely(!rc->extent_root)) {
>   		btrfs_err(fs_info, "missing extent root for extent at bytenr 0");
>   		ret =3D -EUCLEAN;
> -		goto out;
> +		goto out_end;
>   	}
>  =20
>   	ret =3D reloc_chunk_start(fs_info);
> @@ -5800,6 +5814,7 @@ int btrfs_recover_relocation(struct btrfs_fs_info =
*fs_info)
>   	reloc_chunk_end(fs_info);
>   out_end:
>   	put_reloc_control(rc);
> +	destroy_reloc_control(rc);
>   out:
>   	free_reloc_roots(&reloc_roots);
>  =20

