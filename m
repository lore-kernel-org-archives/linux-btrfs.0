Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008991;
	b=Jg2i28lv1Fh/HXnCzz47IZUiekCj4F3B8MbN8WqBfIskWEGQ7ZcyLFGaRSHInoo37W26
	 64AJHLsPJTJHCzO3LqP/5MXH7SLzJhz5YPpIZbCXTN3PorGVSh6ZCJo5hCC9l5q5wD+cQ
	 R54FNViTMG4PmdguIH4FqA/JVrshxuHGzJoLGGdhXEXCv+W1EhUkmdi3Y34grlKXxWq00
	 kirJwpBEJxL6V826PmR9VnFI0lQ6EMzkjdKEx6Inlax37m4hk0ybNfso5OYGnSKAlFj/P
	 n1fgkfu/0MuErovvAR3m4pVB0Il26NtNrDnS2ZrC5IVkktbgodszJbAb2kCMXLuSHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008991;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VAbB6wRZ4Cybe/c0IbDQjOml5kxtNoxz4rMs+h1pIPY=;
	b=AXMVP3Yh0egrrySmZ8hCM5Vgr4vBo4/pUs9TUtxavcAzo+saCeOlb5+//lPJnv/b/eYu
	 6SztptQodVjGzIVxOV+pStD60Foxtxp+qrRnnnH6yFFrbP4U6VFdIIPUK1PFPMPoNaROd
	 3YkB8qxqfm4aOwCrBz6ab2Q/6BsVm3868IXFJcx/BVeQwb7Xyq/OZzMtyNOtnRfEPMYTG
	 bBAR0JUTkSSkwvphlvcZdVNFBhFxuejVQ6FlFKkLInyVEqb3d/Wxw6ziFSdB4mfTkUpbz
	 XHq6Wj2kfgKs6J3OazEEAiuIqA5J48y+I1pWCimjzIb+8MH4B7V7a/p9h9phlnTVhZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683A9606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 03:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683A9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=5sjdo3ymu5hn3hburxjuqdfcue.protonmail2; t=1796008986;
	x=1796268186; bh=VAbB6wRZ4Cybe/c0IbDQjOml5kxtNoxz4rMs+h1pIPY=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IpcJFA4mdoLhxGMYuoGM2gV/yAo13iNPcJXKfqUgm4E1jYhHwjW1LPoWc9rnE/ASI
	 dunYexiYx+aIyR4WyeAyJxaS1Y++gtbS+AEZKYgKJKp7vFJxwsE9FNha4qYezvPZId
	 Tc94MmA+9+EIpbBDJsozMt4nBrRluxKf4hgwjLJMlQBkZ0p+sfZaEnTYicHe1StgWn
	 ZRMdprw4IbrX/rGZfgebFJ/mguGWwhTV3+aWe3AaI+6lgFgRKNX23/40AdM7jgKT0n
	 UAp0GQNbibhDIss4FzHDrsBaUjXu/iieNCBOzqPfdGE49rvyNPt4hEUSgMyPjMHjcb
	 fzOxTj1ZFswTw==
Date: Mon, 30 Nov 2026 03:23:04 +0000
To: "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
From: J <introspect10n@proton.me>
Subject: ENOSPC and unable to add a device to rectify
Message-ID: <OSQwcN1gmKVXtPaSdif2uQ5SMhZXhCr7EH6MktXula8Rlm9ih59PtjSeBRjAyacotcymleVpyPvAhSFTrgwnkGbg14MFmq8D5dGqkzS9crk=@proton.me>
Feedback-ID: 77740891:user:proton
X-Pm-Message-ID: 0a06cd2688d1e7ef75ace1a50aac7ea36136ca20
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

2026.11.29 @ 17:05:42
From: https://superuser.com/questions/1419067/btrfs-root-no-space-left-on-d=
evice-auto-remount-read-only-cant-balance-cant

So I ran:

mount -L "Titan A.E." -o subvol=3D@,noatime,nodev,nosuid,compress=3Dzstd,sp=
ace_cache=3Dv2,rw,clear_cache,skip_balance

and it looks like it failed on that too with ENOSPC.

It does happen to be on luks with FDE (The entire disks are encrypted - ie =
no partition tables) (dm0-dm3) - and then btrfs device add was used with dm=
0/dm1/dm2/dm3. =C2=A0Would this cause space to be estimated wrong? =C2=
=A0The journalctl entry mentions: has XXXXXXXXXXXXXXXXXXX free, is full a n=
umber of times. =C2=A0Thus my question.

What is the fix for this?

I grabbed another drive and formatted it via cryptsetup and I'm ready to ad=
d the the array so I ran:

mount -L "Titan A.E." -o subvol=3D@,noatime,nodev,nosuid,compress=3Dzstd,sp=
ace_cache=3Dv2,rw,clear_cache,skip_balance

again and now I'm getting this:

Nov 29 18:42:19 kernel: BTRFS info (device dm-3): last unmount of filesyste=
m a6b3e68c-c168-4ebd-8f23-a423ce2682b7
Nov 29 18:46:20 kernel: BTRFS info (device dm-3): first mount of filesystem=
 a6b3e68c-c168-4ebd-8f23-a423ce2682b7
Nov 29 18:46:20 kernel: BTRFS info (device dm-3): using sha256 checksum alg=
orithm
Nov 29 18:46:21 kernel: BTRFS info (device dm-3): rebuilding free space tre=
e
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 30998528 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 31850496 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 32735232 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 34668544 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 34947072 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 35618816 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 35733504 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 35848192 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 36110336 mirror 0 wanted 84016 found 84022
Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 37371904 mirror 0 wanted 84016 found 84022
Nov 29 18:46:30 kernel: btrfs_buffer_uptodate: 25 callbacks suppressed
Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 94470144 mirror 0 wanted 84016 found 84022
Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 94486528 mirror 0 wanted 84016 found 84022
Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 94584832 mirror 0 wanted 84016 found 84022
Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 94748672 mirror 0 wanted 84016 found 84022
Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 93093888 mirror 0 wanted 84016 found 84022
Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verify fa=
iled on logical 93126656 mirror 0 wanted 84016 found 84022
Nov 29 18:47:08 kernel: ------------[ cut here ]------------
Nov 29 18:47:08 kernel: !xa_empty(&transaction->delayed_refs.head_refs)
Nov 29 18:47:08 kernel: WARNING: fs/btrfs/transaction.c:174 at btrfs_put_tr=
ansaction+0x13c/0x190, CPU#25: btrfs-transacti/3148200
Nov 29 18:47:08 kernel: Modules linked in: tcp_diag inet_diag uhid snd_seq_=
dummy snd_hrtimer snd_seq snd_seq_device veth nf_conntrack_netlink nft_nat =
nft_masq nft_ct xfrm_user xfrm_algo nft_fib_ipv4 nft_fib nft_chain_nat nf_n=
at nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 nf_tables pppoe rfcomm pppox =
algif_hash algif_skcipher ppp_generic slhc af_alg bnep overlay dm_crypt enc=
rypted_keys trusted tee asn1_encoder vfat fat 8021q mrp garp snd_hda_codec_=
alc882 snd_hda_codec_realtek_lib snd_hda_codec_generic snd_hda_codec_atihdm=
i snd_hda_codec_hdmi intel_rapl_msr snd_hda_intel amd_atl intel_rapl_common=
 snd_hda_codec amd64_edac snd_hda_core btusb kvm_amd snd_intel_dspcfg mt792=
1e btmtk snd_intel_sdw_acpi wireguard btbcm mt7921_common libcurve25519 snd=
_hwdep btintel ip6_udp_tunnel mt792x_lib btrtl kvm ccp snd_pcm udp_tunnel s=
pd5118 asus_armoury mt76_connac_lib snd_timer bluetooth sp5100_tco bridge e=
eepc_wmi aesni_intel atlantic asus_ec_sensors mt76 snd asus_wmi ucsi_acpi g=
f128mul firmware_attributes_class i2c_piix4 stp soundcore
Nov 29 18:47:08 kernel: =C2=A0sparse_keymap rapl intel_wmi_thunderbolt wmi_=
bmof llc typec_ucsi igc macsec mac80211 k10temp i2c_smbus roles ptp pps_cor=
e prom21_xhci libarc4 mousedev joydev typec cfg80211 gpio_amdpt gpio_generi=
c rfkill mac_hid nct6775 nct6775_core dm_mod sg uinput crypto_user hwmon_vi=
d i2c_dev ntsync kvmfr(OE) uas usb_storage thunderbolt nvme nvme_core nvme_=
keyring nvme_auth vmd amdgpu drm_panel_backlight_quirks drm_buddy gpu_sched=
 amdxcp radeon drm_suballoc_helper drm_ttm_helper ttm i2c_algo_bit drm_disp=
lay_helper cec video wmi drm_exec amd libphy mdio_bus vfio_pci vfio_pci_cor=
e irqbypass vfio_iommu_type1 vfio iommufd
Nov 29 18:47:08 kernel: CPU: 25 UID: 0 PID: 3148200 Comm: btrfs-transacti T=
ainted: G =C2=A0 =C2=A0 =C2=A0 =C2=A0W =C2=A0OE =C2=A0 =C2=A0 =C2=A0 7.4.0-=
rc4-1-cachyos-rc #1 PREEMPT(full) =C2=A022790e353feb3216cfedcee068c89bbe5f1=
ff493
Nov 29 18:47:08 kernel: Tainted: [W]=3DWARN, [O]=3DOOT_MODULE, [E]=3DUNSIGN=
ED_MODULE
Nov 29 18:47:08 kernel: Hardware name: ASUS System Product Name/ProArt X670=
E-CREATOR WIFI, BIOS 3112 06/05/2025
Nov 29 18:47:08 kernel: Sched_ext: rusty_1.1.4_x86_64_unknown_linux_gnu (en=
abled+all), task: runnable_at=3D+0ms
Nov 29 18:47:08 kernel: RIP: 0010:btrfs_put_transaction+0x13c/0x190
Nov 29 18:47:08 kernel: Code: 89 df 5b 41 5c 41 5d 41 5e 41 5f e9 5e d1 d2 =
ff 48 83 c3 10 be 03 00 00 00 48 89 df 5b 41 5c 41 5d 41 5e 41 5f e9 74 b3 =
2c 00 <0f> 0b 48 83 bb 40 01 00 00 00 0f 84 09 ff ff ff 0f 0b 48 83 bb 60
Nov 29 18:47:08 kernel: RSP: 0018:ffffd2ac0378fdd0 EFLAGS: 00010282
Nov 29 18:47:08 kernel: RAX: ffff8882ff237828 RBX: ffff8882ff237800 RCX: ff=
ff8882ff237828
Nov 29 18:47:08 kernel: RDX: 0000000000000001 RSI: 0000000000000282 RDI: ff=
ff8882ff237800
Nov 29 18:47:08 kernel: RBP: ffff8882ff237838 R08: 0000000000000001 R09: ff=
ffd2ac0378fdb8
Nov 29 18:47:08 kernel: R10: 0000000000000101 R11: ffffffff8965b608 R12: ff=
ff8882ff237800
Nov 29 18:47:08 kernel: R13: ffff8882ff237870 R14: ffff8883e69bf000 R15: ff=
ff88825b9183e0
Nov 29 18:47:08 kernel: FS: =C2=A00000000000000000(0000) GS:ffff888ffba3000=
0(0000) knlGS:0000000000000000
Nov 29 18:47:08 kernel: CS: =C2=A00010 DS: 0000 ES: 0000 CR0: 0000000080050=
033
Nov 29 18:47:08 kernel: CR2: 0000123ce1d7b004 CR3: 000000078c6b4000 CR4: 00=
00000000f50ef0
Nov 29 18:47:08 kernel: PKRU: 55555554
Nov 29 18:47:08 kernel: Call Trace:
Nov 29 18:47:08 kernel: =C2=A0<TASK>
Nov 29 18:47:08 kernel: =C2=A0btrfs_commit_transaction+0xa3a/0x1180
Nov 29 18:47:08 kernel: =C2=A0? btrfs_init_metadata_block_rsv+0x49/0x60
Nov 29 18:47:08 kernel: =C2=A0transaction_kthread+0x11d/0x1b0
Nov 29 18:47:08 kernel: =C2=A0? __pfx_transaction_kthread+0x10/0x10
Nov 29 18:47:08 kernel: =C2=A0kthread+0x100/0x130
Nov 29 18:47:08 kernel: =C2=A0? __pfx_kthread+0x10/0x10
Nov 29 18:47:08 kernel: =C2=A0ret_from_fork+0x105/0x9f0
Nov 29 18:47:08 kernel: =C2=A0? srso_alias_return_thunk+0x5/0xfbef5
Nov 29 18:47:08 kernel: =C2=A0? __pfx_kthread+0x10/0x10
Nov 29 18:47:08 kernel: =C2=A0ret_from_fork_asm+0x1a/0x30
Nov 29 18:47:08 kernel: =C2=A0</TASK>
Nov 29 18:47:08 kernel: ---[ end trace 0000000000000000 ]---

It is also hanging on the mount instead of returning /sigh...

OK - it returned after a couple of minutes with:

mount: /mnt/titan: fsconfig() failed: No space left on device.
=C2=A0 =C2=A0 =C2=A0 =C2=A0dmesg(1) may have more information after failed =
mount system call.

And the following lines came immediately after the ---[ end trace ... ]--- =
above:

Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): space_info METADA=
TA (sub-group id 0) has 537411584 free, is full
Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): space_info total=
=3D260919263232, used=3D259378659328, pinned=3D0, reserved=3D33849344, may_=
use=3D969211904, readonly=3D131072 zone_unusable=3D0
Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): global_block_rsv:=
 size 0 reserved 0
Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): trans_block_rsv: =
size 0 reserved 0
Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): chunk_block_rsv: =
size 0 reserved 0
Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): remap_block_rsv: =
size 0 reserved 0
Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): delayed_block_rsv=
: size 0 reserved 0
Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): delayed_refs_rsv:=
 size 2037383168 reserved 969211904
Nov 29 18:49:59 kernel: BTRFS error (device dm-3 state I): open_ctree faile=
d: -ENOSPC


So I was initially talking to google and it suggested:

sudo mount -o rw,rescue=3Dnologreplay,skip_balance,compress=3Dzstd,noatime =
-L "Titan A.E." /mnt/titan =C2=A0&& sudo btrfs device add /dev/mapper/titan=
5 /mnt/titan

(I changed to a label vs device) but it's otherwise the command it suggeste=
d):

To which I see in the logs:

[Sun Nov 29 19:00:43 2026] BTRFS info (device dm-3): first mount of filesys=
tem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
[Sun Nov 29 19:00:43 2026] BTRFS info (device dm-3): using sha256 checksum =
algorithm
[Sun Nov 29 19:00:43 2026] BTRFS error (device dm-3): nologreplay must be u=
sed with ro mount option
[Sun Nov 29 19:00:43 2026] BTRFS error (device dm-3): open_ctree failed: -E=
INVAL
[Sun Nov 29 19:01:04 2026] BTRFS info (device dm-3): first mount of filesys=
tem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
[Sun Nov 29 19:01:04 2026] BTRFS info (device dm-3): using sha256 checksum =
algorithm
[Sun Nov 29 19:01:04 2026] BTRFS error (device dm-3): nologreplay must be u=
sed with ro mount option
[Sun Nov 29 19:01:04 2026] BTRFS error (device dm-3): open_ctree failed: -E=
INVAL
[Sun Nov 29 19:02:39 2026] BTRFS info (device dm-3): first mount of filesys=
tem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
[Sun Nov 29 19:02:39 2026] BTRFS info (device dm-3): using sha256 checksum =
algorithm
[Sun Nov 29 19:02:41 2026] BTRFS info (device dm-3): enabling free space tr=
ee
[Sun Nov 29 19:02:41 2026] BTRFS info (device dm-3): use zstd compression, =
level 3
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid verify=
 failed on logical 30801920 mirror 4 wanted 84023 found 84031
[Sun Nov 29 19:03:04 2026] BTRFS warning (device dm-3): missing free space =
info for 9521972903936
<snip 98 lines of the same log spam for brevity>
[Sun Nov 29 19:03:04 2026] BTRFS warning (device dm-3): missing free space =
info for 21425474764800
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid verify=
 failed on logical 30801920 mirror 2 wanted 84031 found 84023
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid verify=
 failed on logical 30801920 mirror 2 wanted 84031 found 84023
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid verify=
 failed on logical 30801920 mirror 1 wanted 84031 found 84023
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid verify=
 failed on logical 30801920 mirror 3 wanted 84031 found 84023
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid verify=
 failed on logical 30801920 mirror 4 wanted 84031 found 84023
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): failed to run delayed=
 ref for logical 26148864 num_bytes 16384 type 176 action 1 ref_mod 1: -5
[Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3 state A): Transaction 8=
4031 aborted (-EIO)
[Sun Nov 29 19:03:04 2026] BTRFS: error (device dm-3 state A) in btrfs_run_=
delayed_refs:2248: errno=3D-5 IO failure
[Sun Nov 29 19:03:04 2026] BTRFS info (device dm-3 state EA): forced readon=
ly

So at this point I'm chicken-and-egg re: I need to free space to free space=
!!!

How in the heck is there not *always* enough reserved space for these kind =
of operations? =C2=A0That feels like a filesystem oversite - am I wrong?

I guess - more to the point - is how to I fix this? =C2=A0I still seem to b=
e able to mount read-only so I can *eventually* back everything up to anoth=
er medium (I have 2 offline backups (ie a 22tb removable drive and a 4xraid=
 0 (not redundant) 18tb of useable storage) that between the 2 systems I ha=
ve a second copy of everything I own - although I need to update those with=
 my latest files /sigh...

I will update my backups regardless. =C2=A0Is there anyway I can get out of=
 this chicken-and-egg without wiping and redoing my entire array?

I can include logs if they would help - I feel like this error isn't new - =
from googling around - I've even encountered errors about a year ago that h=
ad me backing up / starting over fresh and doing raid5 with metadata 1c4 so=
 I wouldn't have metadata failures - at least.

Anyway - I'm at my wits end. =C2=A0Any help would be appreciated.

Thank you (and sorry for the long post)...



J
