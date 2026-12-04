Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401045;
	b=eoJqg2wmejyRdZ+zlXPwcP+pZxrjC68vUUE+D3dmrJMZ8nnkwi3x9J0sQml03vfLeZVr
	 UMYJTOjNrw0UL1A/pVZuQILrFTwDxk0X3XiOam388mFl0/ZRyQC95+gSBbfYySbtrDd1K
	 YTm+GLa9Hm3o4r1E/RmCVTKdVrm3g+Mx677OQcvq0oW5V08xWo+YtBL5jd1IbfS5VZyYQ
	 1ufANRqb9F34qvD0XDuTyBVulcvVnJCDeGtOuy5ea9rQ7yMgYH1gnL4WqECkOVfzjbq18
	 42SCneOs2dyFEEgiubZtXFUf5eal44+AH6iMrWjE1YfnSPBREG053Ow88qrz48vbLhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401045;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UgF2Gl3yyW2ZL2eJDDfNkFTrnmF9XpE2ImpHpXm4csk=;
	b=MepTNthPKeIBEsvGUPs6OhVkL5fCuUlkeBeCTl2ML3hvg7dRtsytbK330UqXVdTMbiYJ
	 RZc5qkzD7fhiUqFiJKdRd8BrK33Cbv+LCqAaPv4ICrbhp51+d4b/nyWItDolM9V+1fSxt
	 K+bahRv1rkmGmwryfQ9kG1SYvc8+mY5vKjO/2kBzJ2Ynsa8QNrn2D/2WfYgFFsYdLqWvX
	 R+eOFg1QCgfUDQBEwkxEsNSD023suwK/eroPcil0+OyG6loo91/l1AH28mjlGZ9mZ2nJF
	 RTN4KkvAvZw1wxYrVJ1sip8zF4rV+204HWoHCSXFzRlF4jENCfDePGhLQ3BJadIEOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=n2em44Eg;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC875606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 16:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC875606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=n2em44Eg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796401042; x=1796660242;
	bh=UgF2Gl3yyW2ZL2eJDDfNkFTrnmF9XpE2ImpHpXm4csk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=n2em44EgEg4fMyGeavayoVCOOtNW4CtDazcxaj9wvZwE7ySox13HXgRPMaVRIGhFe
	 5gSUK+pkav9hFmKyEur81vMKVUUCQzwiJDfg+6yae+RbJk5Bw7Qxha3/Mgn6E0zvF/
	 LTl8I9pkyoAV6I5xrCgzehu/1qI3mFxJ39DQYdQnAzODtNXdCL+W+F6bO/Io7CaBHH
	 sVR7xxd3L0Ih30KqjPE2+W1kDmzJPWB62fONXPKM2L65kkzRFm8Y7GWJyleyJgvhqp
	 /0V1npT20VJv6qCVuBpmas9jXIRcgV/5g91j3lRzIL8rUiIziGetHNaZWovVD2M66s
	 U9QDSeCPDuo2g==
Date: Fri, 04 Dec 2026 16:17:17 +0000
To: Zygo Blaxell <zblaxell@furryterror.org>
From: J <introspect10n@proton.me>
Cc: "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Subject: Re: ENOSPC and unable to add a device to rectify
Message-ID: <5TV5o3kdDmIkt6i5HtPx4Hzh9rWM10agflDOkXqd8IvXZrrL4BsONHwxCKwWL-_qCu6qZa5FUAlBfZelJYLKvpfKLuFGwpbI8IC07Wa-1W0=@proton.me>
In-Reply-To: <aw6JvG7p5ELDfkY1@hungrycats.org>
References: <OSQwcN1gmKVXtPaSdif2uQ5SMhZXhCr7EH6MktXula8Rlm9ih59PtjSeBRjAyacotcymleVpyPvAhSFTrgwnkGbg14MFmq8D5dGqkzS9crk=@proton.me> <aw6JvG7p5ELDfkY1@hungrycats.org>
Feedback-ID: 77740891:user:proton
X-Pm-Message-ID: a3fcdf3727447722c709ac294eb6722e87093335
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

Hello Zygo,

Thank you for the help - it was very much appreciated.

The TL;DR is that my filesystem is definitely hosed.

I ran btrfs check --readonly /dev/mapper/titan1 2>&1 > 2026.12.01-btrfs.che=
ck.txt and I'll let zstd tell the story:

zstd --list 2026.12.01-btrfs.check.readonly.txt.zst=20
Frames  Skips  Compressed  Uncompressed  Ratio  Check  Filename
     1      0    84.4 KiB      2.20 MiB  26.685  XXH64  2026.12.01-btrfs.ch=
eck.readonly.txt.zst

I went through it line by line - well - page by page and I have it down to =
a 2.3KiB text file that I will inline here:

[1/8] checking log skipped (none written)
[2/8] checking root items
[3/8] checking extents
parent transid verify failed on 30801920 wanted 84023 found 84031
Ignoring transid failure

<ref mismatch -> owner ref check spam begins here>
ref mismatch on [30801920 16384] extent item 0, found 1
tree extent[30801920, 16384] root 10 has no backref item in extent tree
backpointer mismatch on [30801920 16384]
owner ref check failed [30801920 16384]
ref mismatch on [37371904 16384] extent item 0, found 1
tree extent[37371904, 16384] root 10 has no backref item in extent tree
backpointer mismatch on [37371904 16384]
ref mismatch on [37928960 16384] extent item 1, found 0
tree extent[37928960, 16384] root 10 has no tree block found
incorrect global backref count on 37928960 found 1 wanted 0
backpointer mismatch on [37928960 16384]
owner ref check failed [37928960 16384]
<ref mismatch -> owner ref check spam continues until..>

ERROR: errors found in extent allocation tree or chunk allocation
[4/8] checking free space tree
<parent transid verify failed -> could not load free space tree spam begins=
 here>
parent transid verify failed on 30801920 wanted 84023 found 84031
Ignoring transid failure
could not load free space tree: No such file or directory
parent transid verify failed on 30801920 wanted 84023 found 84031
Ignoring transid failure
could not load free space tree: No such file or directory
parent transid verify failed on 30801920 wanted 84023 found 84031
Ignoring transid failure
could not load free space tree: No such file or directory
<parent transid verify failed -> could not load free space tree spam contin=
ues until>

<could not load free space tree: No such file or directory spam one-line re=
peated - compressed to one line with uniq but it saved 400k in the text fil=
e continues until>

[5/8] checking fs roots
[6/8] checking only csums items (without verifying data)
[7/8] checking root refs
[8/8] checking quota groups skipped (not enabled on this FS)
ERROR: transid errors in file system
Opening filesystem to check...
Checking filesystem on /dev/mapper/titan1
UUID: a6b3e68c-c168-4ebd-8f23-a423ce2682b7
found 29167908634624 bytes used, error(s) found
total csum bytes: 224962370752
total tree bytes: 259321217024
total fs tree bytes: 1944010752
total extent tree bytes: 1842921472
btree space waste bytes: 27814599289
file data blocks allocated: 262387108212736
 referenced 47295124676608

OK - So like I said - hosed - right?

So this doesn't happen to others in the future (following the advice of a s=
earch engine) is there a fix for attempting to mount with clear_cache if th=
e device has space_cache_v2?

I accidentally mounted it (it happens on reboot) after installing a pcie ca=
rd in the computer late last week so I'm pretty sure it actually mounted th=
e first time before going read-only.

I ran btrfs check then (the first time) but realized that it takes *a while=
* and that I did not redirect the output to a file.

Later I had to reboot because a power connector was missing (I thought it o=
nly needed the extra power for ringing FXS stations).  That second time it =
wouldn't even get through the mount but errored out.  /facepalm for not com=
menting out the /etc/fstab entry /sigh...

I ran the btrfs check *after* that and the (heavily summarized) log above i=
s is the result.

I will begin the data backup -> rebuilding effor in short order using the r=
escue options you have suggested.  I'll probably go to the `ro,rescue=3Dall=
,rescue=3Dusebackuproot_0` direction since I'm currently running Linux Idor=
u 7.4.0-rc4-1-cachyos-rc.

> * Since 882af9f13e83 (v6.14), the rebuild can release its transaction
> handle between block groups, so another thread can commit partway through=
.

Has this problem been addressed already?  Or is it newly discovered?  Or is=
 it somewhere on a todo list (ie it's known about and it's being looked int=
o)?

I only ask because I can access the original journalctl entries if they wou=
ld in anyway help bring about a solution.

The original problem really stems from the inability to add a device during=
 ENOSPC so that transactions can continue (like deletes/syncs/balances/etc.=
..).  My system told me I was down to my last 250-ish *GIGABYTES* of space =
- I'm guessing it did not count the metadata correctly - it's a conky scrip=
t that displays fs_used / fs_size...

So scratch that.

I just mounted with:

mount /dev/mapper/titan1 /mnt/titan -o subvol=3D@,defaults,noauto,noatime,n=
odev,nosuid,compress=3Dzstd,space_cache=3Dv2,ro,rescue=3Dall,rescue=3Duseba=
ckuproot_0

And it mounted successfully.

Then I ran:

btrfs fi usage /mnt/titan/
Overall:
    Device size:=09=09  36.38TiB
    Device allocated:=09=09  36.38TiB
    Device unallocated:=09=09   4.00MiB
    Device missing:=09=09     0.00B
    Device slack:=09=09     0.00B
    Used:=09=09=09  36.00TiB
    Free (estimated):=09=09 289.79GiB=09(min: 289.79GiB)
    Free (statfs, df):=09=09 289.79GiB
    Data ratio:=09=09=09      1.33
    Metadata ratio:=09=09      4.00
    Global reserve:=09=09     0.00B=09(used: 0.00B)
    Multiple profiles:=09=09        no

Data,RAID5: Size:26.57TiB, Used:26.29TiB (98.94%)
   /dev/dm-3=09   8.86TiB
   /dev/dm-1=09   8.86TiB
   /dev/dm-2=09   8.86TiB
   /dev/dm-0=09   8.86TiB

Metadata,RAID1C4: Size:243.00GiB, Used:241.56GiB (99.41%)
   /dev/dm-3=09 243.00GiB
   /dev/dm-1=09 243.00GiB
   /dev/dm-2=09 243.00GiB
   /dev/dm-0=09 243.00GiB

System,RAID1C4: Size:8.00MiB, Used:1.88MiB (23.44%)
   /dev/dm-3=09   8.00MiB
   /dev/dm-1=09   8.00MiB
   /dev/dm-2=09   8.00MiB
   /dev/dm-0=09   8.00MiB

Unallocated:
   /dev/dm-3=09   1.00MiB
   /dev/dm-1=09   1.00MiB
   /dev/dm-2=09   1.00MiB
   /dev/dm-0=09   1.00MiB

So what gives?  How can I be out of space when under Overall it says:
     Free (estimated):=09=09 289.79GiB=09(min: 289.79GiB)

That's *nowhere* near 0 - right?

Is there a bug here or am I just crazy?  I know it says *estimated*.  I als=
o know that 243- 241.56 is still 1.44 GiB!  How is that not enough space to=
 add a device /sigh...

At any rate - I would like to thank you for replying to my plea for help.  =
I appreciate the explanation and the advice for how to 'figure it out' or '=
recover if I can't'!

It will probably be a few days before I get my data copied + verified and I=
 begin the wipe + restore part of all of this.  I have logs + a messed up d=
evice + the willingness to go nuclear on it if I can in any way give back t=
o the community (take one for the team as it were) :)

Just let me know if there is anything I can do.

I guess that's about it for now?

Thank you (again) - and sorry for another long post /sigh...


J

Sent with Proton Mail secure email.

On Tuesday, 1 December 2026 at 03:48, Zygo Blaxell <zblaxell@furryterror.or=
g> wrote:

> On Mon, Nov 30, 2026 at 03:23:04AM +0000, J wrote:
> > 2026.11.29 @ 17:05:42
> > From: https://superuser.com/questions/1419067/btrfs-root-no-space-left-=
on-device-auto-remount-read-only-cant-balance-cant
>=20
> > So I ran:
> >
> > mount -L "Titan A.E." -o subvol=3D@,noatime,nodev,nosuid,compress=3Dzst=
d,space_cache=3Dv2,rw,clear_cache,skip_balance
>=20
> You don't want clear_cache here (or ever, if you're already on space_cach=
e
> v2).  This is not the use case clear_cache is for.
>=20
> clear_cache seems to have bitrotted in v6.14, and can now corrupt
> filesystems.
>=20
> Try `btrfs check --readonly` to see if your filesystem survived.
> Run btrfs check with the filesystem unmounted.  If you're lucky,
> the metadata damage we're seeing in the logs didn't get written
> to disk.
>=20
> Don't mount it read-write again before the btrfs check.
> A successful mount doesn't mean it's undamaged.  To copy data off,
> use `-o ro,rescue=3Dnologreplay` (a plain ro mount still replays
> the log tree, which writes), or `ro,rescue=3Dall` if that fails
> (`ro,rescue=3Dall,rescue=3Dusebackuproot_0` on kernel 7.4-rc to avoid a
> different regression there).
>=20
> The bug:
>=20
> * While the cache rebuild runs, btrfs_run_delayed_refs() returns
> immediately without doing anything (BTRFS_FS_CREATING_FREE_SPACE_TREE
> is set).
>=20
> * Since 882af9f13e83 (v6.14), the rebuild can release its transaction
> handle between block groups, so another thread can commit partway through=
.
>=20
> * That commit writes the superblock without applying its extent tree
> updates. New tree blocks get no extent item, so they look free and
> get reused.
>=20
> * The rebuild also never clears FREE_SPACE_TREE_VALID, so if it is
> interrupted, the next mount trusts a partial tree. The commit message
> of 882af9f13e83 assumes the opposite.
>=20
> The damage needs a transaction commit during the rebuild.  Commits happen
> every 30 seconds by default, so a rebuild running longer than that should
> be enough, and yours was still going at 47 seconds.  I reproduced it on
> a test VM (7.3 with local patches) by forcing commits with commit=3D1:
> about 1.5 seconds into the rebuild the warning fired, the mount failed,
> and btrfs check found extent tree errors.  A later plain read-write mount
> of a copy succeeded, but aborted on the first write after.
>=20
> The log messages that fit:
>=20
> * the 18:47:08 !xa_empty(head_refs) warning comes from the transaction
> kthread during the rebuild, and no abort is flagged. The teardown dump
> also shows leftover delayed ref reservations.
>=20
> * the first transid errors (18:46:25) come before that warning, so the
> damage probably started in the earlier clear_cache mount, whose log wasn'=
t
> sent. The 18:46 mount then reused those blocks and dropped more updates.
>=20
> * the "missing free space info" warnings probably come from a partial
> tree. The log pasted here has no "failed to rebuild" line, so we can't
> see which rebuild was interrupted.
>=20
> > and it looks like it failed on that too with ENOSPC.
>=20
> Maybe.  You didn't post a log from that mount, so can't confirm.
>=20
> It's likely you had a normal metadata ENOSPC before you used clear_cache,
> which would have been recoverable in most cases.  Now you have a
> different problem.
>=20
> > It does happen to be on luks with FDE (The entire disks are encrypted
> > - ie no partition tables) (dm0-dm3) - and then btrfs device add was
> > used with dm0/dm1/dm2/dm3.  Would this cause space to be estimated
> > wrong?  The journalctl entry mentions: has XXXXXXXXXXXXXXXXXXX free,
> > is full a number of times.  Thus my question.
>=20
> > What is the fix for this?
>=20
> For the original ENOSPC, the usual fix is to delete one file at a time,
> with sync after each one, until you have enough metadata space free
> to run a data balance (btrfs balance start -dusage=3D50), at which point
> you'll have some unallocated space to expand metadata.  If it fails with
> a large file, try smaller ones.
>=20
> You can also add more drives, but it's tricky to pull that off when
> you have 0.6% of allocated metadata space free.
>=20
> > I grabbed another drive and formatted it via cryptsetup and I'm ready
> > to add the the array so I ran:
> >
> > mount -L "Titan A.E." -o subvol=3D@,noatime,nodev,nosuid,compress=3Dzst=
d,space_cache=3Dv2,rw,clear_cache,skip_balance
> >
> > again and now I'm getting this:
> >
> > Nov 29 18:42:19 kernel: BTRFS info (device dm-3): last unmount of files=
ystem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
> > Nov 29 18:46:20 kernel: BTRFS info (device dm-3): first mount of filesy=
stem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
> > Nov 29 18:46:20 kernel: BTRFS info (device dm-3): using sha256 checksum=
 algorithm
> > Nov 29 18:46:21 kernel: BTRFS info (device dm-3): rebuilding free space=
 tree
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 30998528 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 31850496 mirror 0 wanted 84016 found 84022
>=20
> This is no longer ENOSPC.  It's potential metadata damage.
>=20
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 32735232 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 34668544 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 34947072 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 35618816 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 35733504 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 35848192 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 36110336 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:25 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 37371904 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:30 kernel: btrfs_buffer_uptodate: 25 callbacks suppressed
> > Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 94470144 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 94486528 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 94584832 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 94748672 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 93093888 mirror 0 wanted 84016 found 84022
> > Nov 29 18:46:30 kernel: BTRFS error (device dm-3): parent transid verif=
y failed on logical 93126656 mirror 0 wanted 84016 found 84022
> > Nov 29 18:47:08 kernel: ------------[ cut here ]------------
> > Nov 29 18:47:08 kernel: !xa_empty(&transaction->delayed_refs.head_refs)
> > Nov 29 18:47:08 kernel: WARNING: fs/btrfs/transaction.c:174 at btrfs_pu=
t_transaction+0x13c/0x190, CPU#25: btrfs-transacti/3148200
> > Nov 29 18:47:08 kernel: Modules linked in: tcp_diag inet_diag uhid snd_=
seq_dummy snd_hrtimer snd_seq snd_seq_device veth nf_conntrack_netlink nft_=
nat nft_masq nft_ct xfrm_user xfrm_algo nft_fib_ipv4 nft_fib nft_chain_nat =
nf_nat nf_conntrack nf_defrag_ipv6 nf_defrag_ipv4 nf_tables pppoe rfcomm pp=
pox algif_hash algif_skcipher ppp_generic slhc af_alg bnep overlay dm_crypt=
 encrypted_keys trusted tee asn1_encoder vfat fat 8021q mrp garp snd_hda_co=
dec_alc882 snd_hda_codec_realtek_lib snd_hda_codec_generic snd_hda_codec_at=
ihdmi snd_hda_codec_hdmi intel_rapl_msr snd_hda_intel amd_atl intel_rapl_co=
mmon snd_hda_codec amd64_edac snd_hda_core btusb kvm_amd snd_intel_dspcfg m=
t7921e btmtk snd_intel_sdw_acpi wireguard btbcm mt7921_common libcurve25519=
 snd_hwdep btintel ip6_udp_tunnel mt792x_lib btrtl kvm ccp snd_pcm udp_tunn=
el spd5118 asus_armoury mt76_connac_lib snd_timer bluetooth sp5100_tco brid=
ge eeepc_wmi aesni_intel atlantic asus_ec_sensors mt76 snd asus_wmi ucsi_ac=
pi gf128mul firmware_attributes_class i2c_piix4 stp soundcore
> > Nov 29 18:47:08 kernel:  sparse_keymap rapl intel_wmi_thunderbolt wmi_b=
mof llc typec_ucsi igc macsec mac80211 k10temp i2c_smbus roles ptp pps_core=
 prom21_xhci libarc4 mousedev joydev typec cfg80211 gpio_amdpt gpio_generic=
 rfkill mac_hid nct6775 nct6775_core dm_mod sg uinput crypto_user hwmon_vid=
 i2c_dev ntsync kvmfr(OE) uas usb_storage thunderbolt nvme nvme_core nvme_k=
eyring nvme_auth vmd amdgpu drm_panel_backlight_quirks drm_buddy gpu_sched =
amdxcp radeon drm_suballoc_helper drm_ttm_helper ttm i2c_algo_bit drm_displ=
ay_helper cec video wmi drm_exec amd libphy mdio_bus vfio_pci vfio_pci_core=
 irqbypass vfio_iommu_type1 vfio iommufd
> > Nov 29 18:47:08 kernel: CPU: 25 UID: 0 PID: 3148200 Comm: btrfs-transac=
ti Tainted: G        W  OE       7.4.0-rc4-1-cachyos-rc #1 PREEMPT(full)  2=
2790e353feb3216cfedcee068c89bbe5f1ff493
> > Nov 29 18:47:08 kernel: Tainted: [W]=3DWARN, [O]=3DOOT_MODULE, [E]=3DUN=
SIGNED_MODULE
> > Nov 29 18:47:08 kernel: Hardware name: ASUS System Product Name/ProArt =
X670E-CREATOR WIFI, BIOS 3112 06/05/2025
> > Nov 29 18:47:08 kernel: Sched_ext: rusty_1.1.4_x86_64_unknown_linux_gnu=
 (enabled+all), task: runnable_at=3D+0ms
> > Nov 29 18:47:08 kernel: RIP: 0010:btrfs_put_transaction+0x13c/0x190
> > Nov 29 18:47:08 kernel: Code: 89 df 5b 41 5c 41 5d 41 5e 41 5f e9 5e d1=
 d2 ff 48 83 c3 10 be 03 00 00 00 48 89 df 5b 41 5c 41 5d 41 5e 41 5f e9 74=
 b3 2c 00 <0f> 0b 48 83 bb 40 01 00 00 00 0f 84 09 ff ff ff 0f 0b 48 83 bb =
60
> > Nov 29 18:47:08 kernel: RSP: 0018:ffffd2ac0378fdd0 EFLAGS: 00010282
> > Nov 29 18:47:08 kernel: RAX: ffff8882ff237828 RBX: ffff8882ff237800 RCX=
: ffff8882ff237828
> > Nov 29 18:47:08 kernel: RDX: 0000000000000001 RSI: 0000000000000282 RDI=
: ffff8882ff237800
> > Nov 29 18:47:08 kernel: RBP: ffff8882ff237838 R08: 0000000000000001 R09=
: ffffd2ac0378fdb8
> > Nov 29 18:47:08 kernel: R10: 0000000000000101 R11: ffffffff8965b608 R12=
: ffff8882ff237800
> > Nov 29 18:47:08 kernel: R13: ffff8882ff237870 R14: ffff8883e69bf000 R15=
: ffff88825b9183e0
> > Nov 29 18:47:08 kernel: FS:  0000000000000000(0000) GS:ffff888ffba30000=
(0000) knlGS:0000000000000000
> > Nov 29 18:47:08 kernel: CS:  0010 DS: 0000 ES: 0000 CR0: 00000000800500=
33
> > Nov 29 18:47:08 kernel: CR2: 0000123ce1d7b004 CR3: 000000078c6b4000 CR4=
: 0000000000f50ef0
> > Nov 29 18:47:08 kernel: PKRU: 55555554
> > Nov 29 18:47:08 kernel: Call Trace:
> > Nov 29 18:47:08 kernel:  <TASK>
> > Nov 29 18:47:08 kernel:  btrfs_commit_transaction+0xa3a/0x1180
> > Nov 29 18:47:08 kernel:  ? btrfs_init_metadata_block_rsv+0x49/0x60
> > Nov 29 18:47:08 kernel:  transaction_kthread+0x11d/0x1b0
> > Nov 29 18:47:08 kernel:  ? __pfx_transaction_kthread+0x10/0x10
> > Nov 29 18:47:08 kernel:  kthread+0x100/0x130
> > Nov 29 18:47:08 kernel:  ? __pfx_kthread+0x10/0x10
> > Nov 29 18:47:08 kernel:  ret_from_fork+0x105/0x9f0
> > Nov 29 18:47:08 kernel:  ? srso_alias_return_thunk+0x5/0xfbef5
> > Nov 29 18:47:08 kernel:  ? __pfx_kthread+0x10/0x10
> > Nov 29 18:47:08 kernel:  ret_from_fork_asm+0x1a/0x30
> > Nov 29 18:47:08 kernel:  </TASK>
> > Nov 29 18:47:08 kernel: ---[ end trace 0000000000000000 ]---
> >
> > It is also hanging on the mount instead of returning /sigh...
> >
> > OK - it returned after a couple of minutes with:
> >
> > mount: /mnt/titan: fsconfig() failed: No space left on device.
> >        dmesg(1) may have more information after failed mount system cal=
l.
> >
> > And the following lines came immediately after the ---[ end trace ... ]=
--- above:
> >
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): space_info ME=
TADATA (sub-group id 0) has 537411584 free, is full
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): space_info to=
tal=3D260919263232, used=3D259378659328, pinned=3D0, reserved=3D33849344, m=
ay_use=3D969211904, readonly=3D131072 zone_unusable=3D0
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): global_block_=
rsv: size 0 reserved 0
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): trans_block_r=
sv: size 0 reserved 0
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): chunk_block_r=
sv: size 0 reserved 0
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): remap_block_r=
sv: size 0 reserved 0
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): delayed_block=
_rsv: size 0 reserved 0
> > Nov 29 18:49:59 kernel: BTRFS info (device dm-3 state I): delayed_refs_=
rsv: size 2037383168 reserved 969211904
> > Nov 29 18:49:59 kernel: BTRFS error (device dm-3 state I): open_ctree f=
ailed: -ENOSPC
>=20
> > So I was initially talking to google and it suggested:
> >
> > sudo mount -o rw,rescue=3Dnologreplay,skip_balance,compress=3Dzstd,noat=
ime -L "Titan A.E." /mnt/titan  && sudo btrfs device add /dev/mapper/titan5=
 /mnt/titan
>=20
> > (I changed to a label vs device) but it's otherwise the command it sugg=
ested):
>=20
> > To which I see in the logs:
> >
> > [Sun Nov 29 19:00:43 2026] BTRFS info (device dm-3): first mount of fil=
esystem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
> > [Sun Nov 29 19:00:43 2026] BTRFS info (device dm-3): using sha256 check=
sum algorithm
> > [Sun Nov 29 19:00:43 2026] BTRFS error (device dm-3): nologreplay must =
be used with ro mount option
> > [Sun Nov 29 19:00:43 2026] BTRFS error (device dm-3): open_ctree failed=
: -EINVAL
> > [Sun Nov 29 19:01:04 2026] BTRFS info (device dm-3): first mount of fil=
esystem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
> > [Sun Nov 29 19:01:04 2026] BTRFS info (device dm-3): using sha256 check=
sum algorithm
> > [Sun Nov 29 19:01:04 2026] BTRFS error (device dm-3): nologreplay must =
be used with ro mount option
> > [Sun Nov 29 19:01:04 2026] BTRFS error (device dm-3): open_ctree failed=
: -EINVAL
> > [Sun Nov 29 19:02:39 2026] BTRFS info (device dm-3): first mount of fil=
esystem a6b3e68c-c168-4ebd-8f23-a423ce2682b7
> > [Sun Nov 29 19:02:39 2026] BTRFS info (device dm-3): using sha256 check=
sum algorithm
> > [Sun Nov 29 19:02:41 2026] BTRFS info (device dm-3): enabling free spac=
e tree
> > [Sun Nov 29 19:02:41 2026] BTRFS info (device dm-3): use zstd compressi=
on, level 3
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid ve=
rify failed on logical 30801920 mirror 4 wanted 84023 found 84031
> > [Sun Nov 29 19:03:04 2026] BTRFS warning (device dm-3): missing free sp=
ace info for 9521972903936
> > <snip 98 lines of the same log spam for brevity>
> > [Sun Nov 29 19:03:04 2026] BTRFS warning (device dm-3): missing free sp=
ace info for 21425474764800
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid ve=
rify failed on logical 30801920 mirror 2 wanted 84031 found 84023
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid ve=
rify failed on logical 30801920 mirror 2 wanted 84031 found 84023
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid ve=
rify failed on logical 30801920 mirror 1 wanted 84031 found 84023
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid ve=
rify failed on logical 30801920 mirror 3 wanted 84031 found 84023
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): parent transid ve=
rify failed on logical 30801920 mirror 4 wanted 84031 found 84023
>=20
> Now it's likely permanent metadata damage.
>=20
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3): failed to run del=
ayed ref for logical 26148864 num_bytes 16384 type 176 action 1 ref_mod 1: =
-5
> > [Sun Nov 29 19:03:04 2026] BTRFS error (device dm-3 state A): Transacti=
on 84031 aborted (-EIO)
> > [Sun Nov 29 19:03:04 2026] BTRFS: error (device dm-3 state A) in btrfs_=
run_delayed_refs:2248: errno=3D-5 IO failure
> > [Sun Nov 29 19:03:04 2026] BTRFS info (device dm-3 state EA): forced re=
adonly
> >
> > So at this point I'm chicken-and-egg re: I need to free space to free s=
pace!!!
> >
> > How in the heck is there not *always* enough reserved space for
> > these kind of operations?  That feels like a filesystem oversite -
> > am I wrong?
>=20
> Normally there is enough metadata allocated to allow data to grow, but
> it's possible to reduce metadata allocations by balancing (which is why
> metadata should never be balanced) or increase metadata usage by doing
> a metadata-intensive operation while the filesystem is very full, like
> a snapshot delete, or millions of mkdir operations (which blows out all
> previous estimates for how much metadata you need).
>=20
> SHA256 csums might throw off some of the estimates for metadata size.
> That's just a guess.  Normally a proper balance regimen has a much
> larger effect.
>=20
> > I guess - more to the point - is how to I fix this?  I still seem
> > to be able to mount read-only so I can *eventually* back everything
> > up to another medium (I have 2 offline backups (ie a 22tb removable
> > drive and a 4xraid 0 (not redundant) 18tb of useable storage) that
> > between the 2 systems I have a second copy of everything I own -
> > although I need to update those with my latest files /sigh...
> >
> > I will update my backups regardless.  Is there anyway I can get out
> > of this chicken-and-egg without wiping and redoing my entire array?
>=20
> Only if btrfs check comes back clean; otherwise, it's wipe and restore.
>=20
> > I can include logs if they would help - I feel like this error isn't
> > new - from googling around - I've even encountered errors about a year
> > ago that had me backing up / starting over fresh and doing raid5 with
> > metadata 1c4 so I wouldn't have metadata failures - at least.
> >
> > Anyway - I'm at my wits end.  Any help would be appreciated.
> >
> > Thank you (and sorry for the long post)...
> >
> >
> > J
> >
> 
