Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798466363;
	b=fTIndKlLDzckPv6mUP7F7pEeJoUns65IP4LQDYZ1q50pAD9YB29ou/H7B+1YswBoFIcY
	 eWrf7xcHePmOxnwYfhvdwgtgUofhuM211pS9fvDT456+X9x1guVYmOIOp4Vf+DMMJG/AY
	 L0vQiyzMk0NiU9/IZxYG0ZOoqXNXnKqzZavIbmSAe26DnTSgMR66CKVzQF2xCrxaAGFIn
	 RmHcL7MOBizP00r+h5Tn4Q1QaA+MRXiAlnMhE+odVgjmjEh6PXFfeU3iYTXgaAbt78wJC
	 mi6SkiZWX+Y0NUxmmrl/aB5IHioY3cxf7CqvKy9bJLgr3c49Auoloxu+ApQiVN05Edg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wQsMW3wOPf/Oyeol+vWzNQBMHXuW3cTWZ4qSEBMNE8U=;
	b=w3/g34qRnxIJepZqCriIxcav7CeeauOyejPsUTHpZ1/JWOTeE7EWS2F+xG+36x38xQyt
	 AwUT+2QTv0Ew+8y5/KKW9n4cG/07u0lg8FLE06GR/fa+zhmjezFz4caFznsemYt+CblN/
	 VNKlj+xuvq993UwkiNzf9kiQPhmQRLgYl5FfHJWA/VFw+eGLyp98ozfZPgpqM4911GW79
	 wAEAJSXsdFhNqn8lND+1kNGlCfgmXNSdOg9Zc26y2dcmcrIPc1EczwKxOv+mgYFgT/Dyg
	 n3ffSML5WGuk3Zb5Ugu2Q/xmhD8fIvmZbsFp9mu001IQFS2T7avN/bEiDIibl3eQDrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zh9kvfeV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DA3606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 13:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zh9kvfeV
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6de3e5774a8so542601a12.0
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 05:59:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798466362; cv=none;
        d=google.com; s=arc-20260327;
        b=jrcQ+/kBBAw53Mel7yEKJ84q6UYCtYnDppmnotSoisRz36hoBGEv/4DG+m8kAxLJlM
         a6k8yxQsFF7Uk+QlD5uUl/4/dCXWb+5XnRbYTZSybE29lleJehcdE5fLs5TG2J2HmgWP
         H1Q5dSQaHBQ/za5o8t+4pSDz07gH4BmMp3rTxtAEPkb7Naam+lGRG6/5lvsUtHTyBH1U
         Z1G95yaEcW53A7TKzvNqXv8Gaa0rxi6MtCrBWOHZLc1mufZQyEvwADJqhw1dw1gX7YYL
         MN7+OpbUOC2ViZJr2T2SxuARN7XP/9dr1RV1IGwvPgaSNAykMyH6Sw2yyvFlawF7qjZq
         MKkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wQsMW3wOPf/Oyeol+vWzNQBMHXuW3cTWZ4qSEBMNE8U=;
        fh=IOI3BSFtc4S+mY5yRaEOyEQVEbaexZFmwOG7FNW1hpE=;
        b=CbezBMM4WcYid2+IYQdz9kxiiw8Fyc1MkWiL8Ci3N4Tu7FqNcaAHyAZPv3ctGeZyAt
         uEyhj8aoSwZfn67iCG6G3GUULh9lL7jtihvkaeoh/NVt9o18oN4DE1Ut4BKCr/GCYTzk
         AxyS5ebAzzXar39R2kCvjlRyZBt1x1gDgVFflOMflep9GQiLM+0cIsjF21HBMwmb5Izw
         DLVeRu1c3hrQ6+reAsavJcKSEawW3X0c94YqlnVqZYDrYM5p+7yRSrSAIcLw3tZeQvkm
         eJ+bEuXfWUWAMmaFOxRyEcHXSTYLr5e6dvsdT0d0KAzu/g9lM6H8LzoAg65uW9qks6OX
         Yqdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466362; x=1799071162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQsMW3wOPf/Oyeol+vWzNQBMHXuW3cTWZ4qSEBMNE8U=;
        b=zh9kvfeVozvz648pOx2Q7HYqPwKzrDCePAcDxI3omdG4cvMDCU+kvjedpvUgpmXSpy
         tM/tB1oJuuaOXO6/nGo4VJxum3cChCrS3TqMFjk0qdSgRHemsv7GGKPJttD/IfSam1f0
         YijSJHqyZ+HwMNCv1EIqxYKQpanReKvbdCqZkTyHYXO5AzXlWnvr+4TN/Qfl+zti92Pg
         Du0mG6Eo6W3OPUkIE8xn7X9YCBjU9Ugv0Ugcc3mKfxP418Jklk1wlVw33g8C3Zo9/pI6
         RD0BGFUj18ymSwyww2E7hujid17T4O4i6k7GZWSNzuhnMBXX/GVBHsPEqx+uBcS7bAz0
         7yCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466362; x=1799071162;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wQsMW3wOPf/Oyeol+vWzNQBMHXuW3cTWZ4qSEBMNE8U=;
        b=y2hGIJsIMkAjG4pOAg+/oypGlAxx4RYICxvkz7cNkyDee3TsDpBmkyIY8TRW13YPLp
         2yYCIzBuHNDVQCV0Fd3/ToYMzU6IFzFQC2qN3yBIwXx7Ku1kZABtrGtwNt6dnzDYlCr7
         HuMw/UxCGzgWKISGYR5OiPGyrUEU6srGh+Ht+FAvDDf4V0w41TZUf3tdxLbn9KX928D8
         5Nq7NPpLsSUoszaC/Zv2dPpqwOey26j235ENebXCMOTcfmR3h6QnbM3EW9KPonWk4Wyg
         gyI0lpX01YUvJvmqdFJpUJcTthlZ5CCKuUOhmzZ4u2xuNFyKX3h3c0yHPv3X78mpqrQ3
         ZUfA==
X-Gm-Message-State: AB4q+uHrWiioqS0BJpag3ORVGswwjg5ixecnxpa6EVn+bReYAYNFgd77
	mFUxiS9Hq0jJS43MbJuwPta779tnCXdhInn9EHnP09Ylg9U/1bHh/sXWM6QmCeFBHiy7k5iOB7y
	in834kJhahjcmPpBBUTNrxKZvN/a3hcOKhn+JFpM=
X-Gm-Gg: AZFdTZeEQCs3vdvInTqma7+tmtiy9My1wZ0qA3TC93TNfWDJHBFABRVxOcjZJSa/3ZT
	Yy+DvWtHumlk9us1928Bp50A/o7ZlhMPfCsaw3IfZqDQzGNCAmBlcPWbCn0pyScb3cU2rtckiUp
	iGVivp4DGCnSMqj/gYrpQDEIt4oLHjDzcVRp86SJbL6vDE5iqrpytbwxXG+ykJwjXo7DIaYEVxc
	kmt5pCrq4W104RHp1hBL/yqmxv8l1dWOHlEDi9lQMi4wBbF+m7spyL2Jusl56qnHaJtMY99H6j5
	hiKNmiU4iQnNkuBiXJQ1GApkzYIaUR2QiXEm9K51mZaZehY4lF4UUqLLwajDeCND8aFdulEt/9m
	9wyxPIWe1yyquzefuSkBblwNrQkcnG4uazwoS31WXgL5Wk5O7e46gxzoUrG4HuQqV6W0t3NyYnk
	ghjZ4iqGZ6o5bXqheWmouG4Y4Lrn4fVazZTDjlhqhWq9lhmQT4GCjAmxsBufAWFFSzWA3Ixp6vH
	cMrNkzisC2iTJ1MMa/pgzm4EEI=
X-Received: by 2002:a05:6402:3512:b0:6d4:41b0:f6f2 with SMTP id
 4fb4d7f45d1cf-6d441b0ff64mr8191123a12.43.1798466361686; Mon, 28 Dec 2026
 05:59:21 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMMi5of4S=S9P2gUaJV2e=9xd3X5Obih7j-7Dwy4f7_=pSsm-Q@mail.gmail.com>
In-Reply-To: <CAMMi5of4S=S9P2gUaJV2e=9xd3X5Obih7j-7Dwy4f7_=pSsm-Q@mail.gmail.com>
From: Fanda <fandik.herink@gmail.com>
Date: Mon, 28 Dec 2026 13:58:50 +0000
X-Gm-Features: Aa3M54oKI-Z6BQRTqTxKV6VIoHnlVMmYqFBC_GTr_a8EihMdcv4AeLKen7NfsPg
Message-ID: <CAMMi5od__wRZHkB8WDWMqUAy0rSbPOqBuYgY9aqhvuwcBM10EA@mail.gmail.com>
Subject: Re: Corrupt leaf (root 257, ino 1734937) after crash; zero-log done;
 8 uncorrectable scrub errors on one metadata block + orphan cleanup failing (-EINVAL)
To: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Additional information: the failed orphan cleanup is not harmless on my
system. At every boot, the first mount of the home subvolume fails, so syst=
emd
drops to the emergency shell. After I press Enter, a second mount attempt
succeeds and the system runs normally. I believe subvol=3Dhome is tree 257.

Correction to point c) of my first message: the orphan-cleanup errors do no=
t
only show up some time after boot. They are logged during the first mount o=
f
the home subvolume (see below), at the very start of each boot.

=3D=3D Journal (var-home.mount), boot of 28 Dec 2026 =3D=3D
systemd[1]: Mounting var-home.mount - /var/home ...
mount[1064]: mount: /var/home: wrong fs type, bad option, bad superblock on
  /dev/nvme1n1p3, missing codepage or helper program, or other error.
systemd[1]: var-home.mount: Mount process exited, code=3Dexited, status=3D3=
2/n/a
systemd[1]: Failed to mount var-home.mount - /var/home.
systemd[1]: Dependency failed for local-fs.target - Local File Systems.
systemd[1]: Started emergency.service - Emergency Shell.
(after pressing Enter, ~11 s later)
systemd[1]: Mounting var-home.mount - /var/home ...
systemd[1]: Mounted var-home.mount - /var/home.

=3D=3D Kernel log, same boot, during the failed first mount =3D=3D
BTRFS info (device nvme1n1p3): swapfile activated on root 258 ino
433983, pinned down 46170898432 bytes from 43 block group(s)
BTRFS warning (device nvme1n1p3): block groups with swapfile extents
will not be scrubbed or balanced
BTRFS warning (device nvme1n1p3): checksum verify failed on logical
550108725248 mirror 1 wanted 0x142c1b7c found 0x1bad9f69 level 0
BTRFS warning (device nvme1n1p3): checksum verify failed on logical
550108725248 mirror 2 wanted 0x142c1b7c found 0x1bad9f69 level 0
BTRFS error (device nvme1n1p3): Error removing orphan entry, stopping
orphan cleanup
BTRFS error (device nvme1n1p3): could not do orphan cleanup -EINVAL

=3D=3D /etc/fstab (relevant lines) =3D=3D
UUID=3D14a2152e-88b5-41ac-8d81-57c4dc6f02c2 /     btrfs
subvol=3Droot,compress=3Dzstd:1,ro 0 0
UUID=3D14a2152e-88b5-41ac-8d81-57c4dc6f02c2 /home btrfs
subvol=3Dhome,compress=3Dzstd:1 0 0
UUID=3D14a2152e-88b5-41ac-8d81-57c4dc6f02c2 /var  btrfs
subvol=3Dvar,compress=3Dzstd:1 0 0

So the orphan cleanup runs at mount time of the home subvolume, reads the
unreadable leaf 550108725248 (both DUP copies fail the checksum), and retur=
ns
-EINVAL, which makes the first mount fail.

Additional question:
6. Is there a safe way to remove the stuck orphan item (for the deleted ino=
de
   1734937) or to make the home subvolume mount cleanly on the first attemp=
t,
   without recreating the filesystem? I have a verified backup and can
   unmount and run diagnostics from an initramfs shell if useful.

Thank you again.

Best regards,
Frantisek Herink

po 28. 12. 2026 v 12:19 odes=C3=ADlatel Fanda <fandik.herink@gmail.com> nap=
sal:
>
> Hello,
>
> After an application freeze I have an unreadable metadata leaf and an
> orphan item that
> cannot be cleaned up. I would like to know the safest way to get rid of b=
oth
> without reformatting.
>
> =3D=3D System =3D=3D
> Distro: Bazzite (Fedora Atomic based), KDE
> Kernel: 7.3.9-ogc1.1.fc45.x86_64
> btrfs-progs: btrfs-progs v7.1
>   (-EXPERIMENTAL -INJECT -STATIC +LZO +ZSTD +UDEV +FSVERITY +ZONED
> CRYPTO=3Dlibgcrypt)
> Device: /dev/nvme1n1p3, single device, 1.77 TiB used of 3.64 TiB
> Mount options of /var:
> rw,relatime,seclabel,ssd,discard=3Dasync,space_cache=3Dv2,subvolid=3D258,=
subvol=3D/var
> Tree 257 is the subvolume holding the affected files from my home directo=
ry;
> /var itself is mounted from subvolid=3D258
> Hardware: ASUS TUF B550-PLUS, 2x16 GB G.Skill DDR4-3600 CL16 (D.O.C.P. on=
)
> Hardware checks: MemTest86+ 8 passes, 0 errors, with D.O.C.P. on.
> SMART: Critical Warning 0x00, Media and Data Integrity Errors 0,
> Percentage Used 1 %. "btrfs device stats": all counters 0.
>
> $ sudo btrfs filesystem show /var
> Label: 'bazzite'  uuid: 14a2152e-88b5-41ac-8d81-57c4dc6f02c2
>         Total devices 1 FS bytes used 1.77TiB
>         devid    1 size 3.64TiB used 1.94TiB path /dev/nvme1n1p3
>
> $ sudo btrfs filesystem usage /var
> Overall:
>     Device size:                   3.64TiB
>     Device allocated:              1.94TiB
>     Device unallocated:            1.70TiB
>     Device missing:                  0.00B
>     Device slack:                    0.00B
>     Used:                          1.78TiB
>     Free (estimated):              1.86TiB      (min: 1.01TiB)
>     Free (statfs, df):             1.86TiB
>     Data ratio:                       1.00
>     Metadata ratio:                   2.00
>     Global reserve:              512.00MiB      (used: 0.00B)
>     Multiple profiles:                  no
>
> Data,single: Size:1.93TiB, Used:1.77TiB (91.73%)
>    /dev/nvme1n1p3          1.93TiB
>
> Metadata,DUP: Size:7.00GiB, Used:4.85GiB (69.33%)
>    /dev/nvme1n1p3         14.00GiB
>
> System,DUP: Size:8.00MiB, Used:256.00KiB (3.12%)
>    /dev/nvme1n1p3         16.00MiB
>
> Unallocated:
>    /dev/nvme1n1p3          1.70TiB
>
> =3D=3D What happened =3D=3D
> 1. Sun 27 Dec 2026, 15:44: the machine resumed from hibernation (S4, swap=
file
>    on this btrfs filesystem with resume_offset). It ran normally for ~8 h=
.
> 2. 23:34:54 (local time), while Roblox (Sober, Flatpak) was running, the =
last
>    kernel message in the journal was:
>
>    BTRFS critical (device nvme1n1p3): corrupt leaf: root=3D257 block=3D55=
0123732992
>    slot=3D109 ino=3D1734937 file_offset=3D87371776, invalid offset for fi=
le extent,
>    have 16, should be aligned to 4096
>
>    The system then stopped being usable (permission errors, apps hanging)=
.
>    The filesystem apparently went read-only, and nothing more was logged.
>    Inode 1734937 is
>    ~/.var/app/org.vinegarhq.Sober/data/sober/appData/rbx-storage.db
>    (a SQLite database). The "16" looks like a single flipped bit.
> 3. On the next boot the filesystem would not mount. Emergency shell:
>    "failed to recover log trees", "open_ctree failed", errno=3D-5 (log re=
play).
> 4. From the emergency shell I ran: btrfs rescue zero-log /dev/nvme1n1p3
>    The system then booted normally.
> 5. I deleted the damaged file (rbx-storage.db and its -wal/-shm files).
>
> =3D=3D Current state =3D=3D
> a) btrfs scrub (btrfs scrub start -Bd /var): 8 uncorrectable "verify" err=
ors.
>    All of them are on the same metadata leaf, logical 550108725248, 4 adj=
acent
>    4 KiB addresses x 2 copies (DUP). Both copies are identically wrong:
>    "wanted 0x142c1b7c found 0x1bad9f69". No data csum errors.
>    NOTE: this is a different logical address from the block in the
>    "corrupt leaf" message above (550123732992). I do not know whether the
>    two are related. (Swapfile areas are skipped by scrub, as expected.)
>
> b) btrfs inspect-internal dump-tree -b 550108725248 cannot read the block=
.
>
> c) Kernel log (current boot, at ~5110 s uptime):
>    [ 5110.999513] BTRFS error (device nvme1n1p3): Error removing
> orphan entry, stopping orphan cleanup
>    [ 5110.999515] BTRFS error (device nvme1n1p3): could not do orphan
> cleanup -EINVAL
>    The filesystem stays rw, there is no abort or forced readonly.
>
> d) btrfs check --readonly (original mode, unmounted, from initramfs shell=
)
>    reports about 250,000 lines like "root 257 inode ... errors 2001, no i=
node
>    item, link count wrong" and "unresolved ref dir ...", for files in man=
y
>    folders (Steam, KDE and browser config files, shader caches).
>    Full output (about 250k lines) available on request. I can re-run it
>    and upload it.
>
> e) btrfs check --readonly --mode=3Dlowmem (unmounted). Every error refers=
 to
>    the same block. The output is dominated by this repeated message:
>      checksum verify failed on 550108725248 wanted 0x142c1b7c found 0x1ba=
d9f69
>      Csum didn't match
>      ERROR: errors found in extent allocation tree or chunk allocation
>      ERROR: errors found in fs roots
>      found 1958703751168 bytes used, error(s) found
>    There are no "no inode item" lines in this mode.
>
> f) Reading every file: with the system running,
>    "find ~ -xdev -printf '%i %s\n'" (forces an inode lookup for every ent=
ry,
>    including Steam, Workshop and caches) returned 0 errors. A tar backup =
of
>    my home folder (excluding Steam games/workshop/caches) read everything
>    with no I/O errors. The backup is stored on a separate NTFS disk.
>
> I did NOT run btrfs check --repair, because I suspect the original-mode
> output is a result of the unreadable leaf (the 250k entries are probably
> false positives) and I do not want it to modify good data.
>
> =3D=3D Questions =3D=3D
> 1. Is the only real damage one leaf (550108725248) plus the orphan item f=
or
>    the deleted inode 1734937? How does it relate to the leaf at block
>    550123732992 named in the original "corrupt leaf" message? Is the
>    original-mode "no inode item" flood really just caused by the unreadab=
le
>    leaf?
> 2. What is the safest way to remove the stuck orphan item and the broken
>    leaf? For example, a specific "btrfs rescue" option, a newer btrfs-pro=
gs,
>    or a targeted manual fix?
> 3. Is it safe to keep using this filesystem as it is until then?
> 4. Would "btrfs check --repair" (original or lowmem) be safe here, or wou=
ld
>    it act on false errors?
> 5. Is there anything else you need? (I can unmount it and provide
>    "btrfs inspect-internal dump-tree" or "btrfs-image" output if useful.)
>
> I have a full backup of my home folder, so I can try suggested fixes. I w=
ill
> not run anything destructive without your confirmation.
>
> Thank you for your time.
>
> As a disclaimer, I am doing the troubleshooting with CoPilot-Claude
> models, since I dont have a broad knowledge regarding this topic. I
> will do my best to provide anything needed.
>
> Best regards,
> Frantisek Herink
