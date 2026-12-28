Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798460396;
	b=KybP0rMlkUx+vk7zsXUYAtGIq9PKO/ElN3Au6OlaKoxpSvIrvIYN/JhrM3qkv9nGYvaQ
	 +8c5j4fSihQ6WO5lG2uubH8LVHOWHWxfHClz3BUOnTNoUAPsxy9yYPrEnc8ZDlWQYcCrj
	 8/iMzTK6/SM+xpDOt8rPEwjrD+Uyg1jP2/zhAmIhtxafI0sF+z7PnNfR2JmyQgptQ9wJu
	 4/XBcnDdq70Ci8c8KkkPclsAAGNwgMVg9ZAwlI7Dn7n1i4XwOlFWyWD2CISQk/04FuOgl
	 u4eKGmAYC2QbpXkcJ02krDCXKArrf+ZgYo3yVz7zq7N6rX9mLxRNL5VUhzsJotScyzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=QcphZuxlUz5vTWQRzsUCqdS7LGimxm9EGhPdqMHf6vg=;
	b=DlJmspPyoVoXC8B/OXmMedSo53bUelKRqwJP5oNMJ14Ltqju+7S5NQuWKa7Gc1d2/7SJ
	 +y3it/ch0Fj5BismCq9tTkPxt6RMDEfl8VC1MWW21rgW8NUIon0bZrtHtDwkCtnem+tOk
	 alQn1vuKdTKP5/Q2Vs8QFeqrffgnBdg53+sCuHNzdElN7njOWkC85d9dMZGt27dZvXYpz
	 pKeOAi9bGmNsAvKx7LXzq10/okCt4Vck/5WmOqm8CDrEpkeieouHS1BDNyYERUDJy13WB
	 ICOKsdXzEU9anSk0p32arMqT5srlXUu18Z7ZZ+sWRJZ101VYnKBRPRy+wbUQRdEg83g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlVsYQJL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D312F606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 12:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D312F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rlVsYQJL
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56c8410f28so984417966b.0
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 04:19:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798460394; cv=none;
        d=google.com; s=arc-20260327;
        b=QQzikhZJ0nnjwRa2XihkNFcmAYLgyl9Ftj+uFlfg35OvnLIK4z/pSXuioV2WcxTeWa
         ii1sAnQLAbQb1hWC6h6eN4Y1W5eDOXM3cArrwX5in6m4UNj2i75g4Ip/zxiiuORKmBRM
         QpWbE3QyA4BTLaTNKGO05v5DBKOXUGZXLpzz4s+M+hWhzpp3kRas3diSzV6aA0keU5Uz
         cbGgBV5Xubu/eEcVC752HbnFbuRT844/G6U4N6cftB21uGgj5RlHgX6vddWbI1tknsbe
         stXPGLcJOaBlahaXpt5zsUYBWiiBMnhInjFfMn2YDyCQ4doDpeRsDdQy8btjSCZB/XSm
         D/+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QcphZuxlUz5vTWQRzsUCqdS7LGimxm9EGhPdqMHf6vg=;
        fh=IOI3BSFtc4S+mY5yRaEOyEQVEbaexZFmwOG7FNW1hpE=;
        b=ECGcpifjkR1CD/LxY6VhT1tPU/iENbFSZ7QJiILuV8AEusfaafm+c88+iGCDpNQ7PW
         OGKMd5ZsZTLZXtqRhewrvjd2aKzOhxT5Bv+oNOZ2N3ro1LnZ1aQpAH8/CV1MItOBOdZf
         h1m1jN16iSNfnASQbLJAP7SE6glUTqcXRjSDM7lJzoL/FjctgtVQw7H75bwbfDEWQ/J0
         0CanEp/ebZgvojGzFBMwHiUicVfVkipUWdYzCqIGUePwaUnEsM8UJuWViyrOlZleqcqx
         qfe0wbu5o6LKARoa4tQZwVKPqv1rsbr7a7qBUHP3xYAy2EA+iYcv/i/R8mllp9aB1PYx
         BTjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460394; x=1799065194; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QcphZuxlUz5vTWQRzsUCqdS7LGimxm9EGhPdqMHf6vg=;
        b=rlVsYQJLP4S+ToPTFuSAbsotdsYWrB9dIZu7PmzEKd6PajY85qgfEjjztADLW7krwY
         Az2usDZ8H9myoLjk4iyfcFIHY2iixDEVbnkkSLFLJ3e+jumVRXO9jdLGZWZ4JjQrXEOg
         aBcWjJM/r7jooWNPeoLffJR3naHxsOHSBroqAfAPQroh3X3P7NZzqu2seun2ngpxICb9
         EtHgEWw9dDURSJmh+e48jNCpejryIuZF3OcdcHe4HUWPrXS6/kr6vgcYP1crncVL00S+
         06o+G9owbWeck2oCiAHLJTwNep4FDMkdwaIoggLiuVuiCffP8IwzFQr+7VCudkNvvnWs
         Susg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460394; x=1799065194;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QcphZuxlUz5vTWQRzsUCqdS7LGimxm9EGhPdqMHf6vg=;
        b=VQ7Q/Tj8/ZimObaGlp4k+GYMKjSWajQ50P5U6yI49D0vYUWJPepEiRNdrIhXEPfktr
         XiK6gjiucJuaxRVBubjZ/3s0AeC5sGXIc6N47zU2MFEvVQAgWlB+C9pCT7V4QGHFQ4PX
         D8xA5EWtS8JrEZk0T3fZRjsWZbW9XvrwH9A22JGup0si+iP43GLef+6/YzEocGgc1PnJ
         Y3BUhwDf5riSC1mcSgXRApOEwZE0d9uf0w74awFYqW9ElQTWUIirF2FXjWkGM4pPKyQ1
         z585siEd1uzISWqPT0Lxs3XGHPQP5Bn0stUlpdDFRRSqgPba+ARHZ9KXT0dAhS9diKqJ
         QIUw==
X-Gm-Message-State: AB4q+uGMY6xFZyuheP7a7e4xNHMssakWrjhMZV2ynJon+AfzXAfEPNQX
	lJpuhyAJjkUMOKk/vvbOnZdlbEz4TdEtJBGHTjwJa8vzhEPAwpIwY9evjwGrtfy9vlIG0d7oKDB
	aOWD0v4biNkvviwyGiXlVfjK7LLqXol5WnS9anrA=
X-Gm-Gg: AZFdTZd0MEWEjrNw8KjOHY4oxkskya7GZ2UASUG5x6/4D6tX/HUxjWRDE915UIz58k7
	GFV1mnaj1pmr3G/9Bao1cG8726h/ko7pAaXqlZvfLi8Oba0KgeynM9EgnsftxVxFCTCefrjg1IS
	P1jnSNc0wtuRqvkhi1GPO3E3goQPtnDqQy650hNYwqfo6ERfxn3I+yd5vhHTl6XX6O9rUY+xjbQ
	3hRf5PsDlhHmkokxulvtKpbmx53MyjIk9G1rsNkKsVLKyUaUEav67q6lVEMywrW4mrqiMeUEV6A
	/Srux4MT/6ielQW5vM8+U6rs7OmhTpp5lluoaG79ZSNgueBIA7MFzSCih5uTwr/OpBdKNaCZPop
	5CY/budy6iTT5cGPHwfntZdk+Q+ETIqIR8UUXupMhpJlrhug5HCJTWIg/AUgcqdcl2ROknxxADB
	NzmfLLwKqF+NpzuNNeBQDqdI/2eEqgvfFI9ykrMAWYyuM28UnY0xlYE500WcKZqMbHUREPu3oUz
	Yd9
X-Received: by 2002:a17:906:630c:b0:c59:a638:775b with SMTP id
 a640c23a62f3a-c59e126d839mr1163810666b.8.1798460394001; Mon, 28 Dec 2026
 04:19:54 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Fanda <fandik.herink@gmail.com>
Date: Mon, 28 Dec 2026 12:19:21 +0000
X-Gm-Features: Aa3M54qyolpQ8TECD6LE0vPSdycKB6qG3k4Kuw_V5pS4ayovKN2V-TgsA9tydX4
Message-ID: <CAMMi5of4S=S9P2gUaJV2e=9xd3X5Obih7j-7Dwy4f7_=pSsm-Q@mail.gmail.com>
Subject: Corrupt leaf (root 257, ino 1734937) after crash; zero-log done; 8
 uncorrectable scrub errors on one metadata block + orphan cleanup failing (-EINVAL)
To: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

After an application freeze I have an unreadable metadata leaf and an
orphan item that
cannot be cleaned up. I would like to know the safest way to get rid of both
without reformatting.

== System ==
Distro: Bazzite (Fedora Atomic based), KDE
Kernel: 7.3.9-ogc1.1.fc45.x86_64
btrfs-progs: btrfs-progs v7.1
  (-EXPERIMENTAL -INJECT -STATIC +LZO +ZSTD +UDEV +FSVERITY +ZONED
CRYPTO=libgcrypt)
Device: /dev/nvme1n1p3, single device, 1.77 TiB used of 3.64 TiB
Mount options of /var:
rw,relatime,seclabel,ssd,discard=async,space_cache=v2,subvolid=258,subvol=/var
Tree 257 is the subvolume holding the affected files from my home directory;
/var itself is mounted from subvolid=258
Hardware: ASUS TUF B550-PLUS, 2x16 GB G.Skill DDR4-3600 CL16 (D.O.C.P. on)
Hardware checks: MemTest86+ 8 passes, 0 errors, with D.O.C.P. on.
SMART: Critical Warning 0x00, Media and Data Integrity Errors 0,
Percentage Used 1 %. "btrfs device stats": all counters 0.

$ sudo btrfs filesystem show /var
Label: 'bazzite'  uuid: 14a2152e-88b5-41ac-8d81-57c4dc6f02c2
        Total devices 1 FS bytes used 1.77TiB
        devid    1 size 3.64TiB used 1.94TiB path /dev/nvme1n1p3

$ sudo btrfs filesystem usage /var
Overall:
    Device size:                   3.64TiB
    Device allocated:              1.94TiB
    Device unallocated:            1.70TiB
    Device missing:                  0.00B
    Device slack:                    0.00B
    Used:                          1.78TiB
    Free (estimated):              1.86TiB      (min: 1.01TiB)
    Free (statfs, df):             1.86TiB
    Data ratio:                       1.00
    Metadata ratio:                   2.00
    Global reserve:              512.00MiB      (used: 0.00B)
    Multiple profiles:                  no

Data,single: Size:1.93TiB, Used:1.77TiB (91.73%)
   /dev/nvme1n1p3          1.93TiB

Metadata,DUP: Size:7.00GiB, Used:4.85GiB (69.33%)
   /dev/nvme1n1p3         14.00GiB

System,DUP: Size:8.00MiB, Used:256.00KiB (3.12%)
   /dev/nvme1n1p3         16.00MiB

Unallocated:
   /dev/nvme1n1p3          1.70TiB

== What happened ==
1. Sun 27 Dec 2026, 15:44: the machine resumed from hibernation (S4, swapfile
   on this btrfs filesystem with resume_offset). It ran normally for ~8 h.
2. 23:34:54 (local time), while Roblox (Sober, Flatpak) was running, the last
   kernel message in the journal was:

   BTRFS critical (device nvme1n1p3): corrupt leaf: root=257 block=550123732992
   slot=109 ino=1734937 file_offset=87371776, invalid offset for file extent,
   have 16, should be aligned to 4096

   The system then stopped being usable (permission errors, apps hanging).
   The filesystem apparently went read-only, and nothing more was logged.
   Inode 1734937 is
   ~/.var/app/org.vinegarhq.Sober/data/sober/appData/rbx-storage.db
   (a SQLite database). The "16" looks like a single flipped bit.
3. On the next boot the filesystem would not mount. Emergency shell:
   "failed to recover log trees", "open_ctree failed", errno=-5 (log replay).
4. From the emergency shell I ran: btrfs rescue zero-log /dev/nvme1n1p3
   The system then booted normally.
5. I deleted the damaged file (rbx-storage.db and its -wal/-shm files).

== Current state ==
a) btrfs scrub (btrfs scrub start -Bd /var): 8 uncorrectable "verify" errors.
   All of them are on the same metadata leaf, logical 550108725248, 4 adjacent
   4 KiB addresses x 2 copies (DUP). Both copies are identically wrong:
   "wanted 0x142c1b7c found 0x1bad9f69". No data csum errors.
   NOTE: this is a different logical address from the block in the
   "corrupt leaf" message above (550123732992). I do not know whether the
   two are related. (Swapfile areas are skipped by scrub, as expected.)

b) btrfs inspect-internal dump-tree -b 550108725248 cannot read the block.

c) Kernel log (current boot, at ~5110 s uptime):
   [ 5110.999513] BTRFS error (device nvme1n1p3): Error removing
orphan entry, stopping orphan cleanup
   [ 5110.999515] BTRFS error (device nvme1n1p3): could not do orphan
cleanup -EINVAL
   The filesystem stays rw, there is no abort or forced readonly.

d) btrfs check --readonly (original mode, unmounted, from initramfs shell)
   reports about 250,000 lines like "root 257 inode ... errors 2001, no inode
   item, link count wrong" and "unresolved ref dir ...", for files in many
   folders (Steam, KDE and browser config files, shader caches).
   Full output (about 250k lines) available on request. I can re-run it
   and upload it.

e) btrfs check --readonly --mode=lowmem (unmounted). Every error refers to
   the same block. The output is dominated by this repeated message:
     checksum verify failed on 550108725248 wanted 0x142c1b7c found 0x1bad9f69
     Csum didn't match
     ERROR: errors found in extent allocation tree or chunk allocation
     ERROR: errors found in fs roots
     found 1958703751168 bytes used, error(s) found
   There are no "no inode item" lines in this mode.

f) Reading every file: with the system running,
   "find ~ -xdev -printf '%i %s\n'" (forces an inode lookup for every entry,
   including Steam, Workshop and caches) returned 0 errors. A tar backup of
   my home folder (excluding Steam games/workshop/caches) read everything
   with no I/O errors. The backup is stored on a separate NTFS disk.

I did NOT run btrfs check --repair, because I suspect the original-mode
output is a result of the unreadable leaf (the 250k entries are probably
false positives) and I do not want it to modify good data.

== Questions ==
1. Is the only real damage one leaf (550108725248) plus the orphan item for
   the deleted inode 1734937? How does it relate to the leaf at block
   550123732992 named in the original "corrupt leaf" message? Is the
   original-mode "no inode item" flood really just caused by the unreadable
   leaf?
2. What is the safest way to remove the stuck orphan item and the broken
   leaf? For example, a specific "btrfs rescue" option, a newer btrfs-progs,
   or a targeted manual fix?
3. Is it safe to keep using this filesystem as it is until then?
4. Would "btrfs check --repair" (original or lowmem) be safe here, or would
   it act on false errors?
5. Is there anything else you need? (I can unmount it and provide
   "btrfs inspect-internal dump-tree" or "btrfs-image" output if useful.)

I have a full backup of my home folder, so I can try suggested fixes. I will
not run anything destructive without your confirmation.

Thank you for your time.

As a disclaimer, I am doing the troubleshooting with CoPilot-Claude
models, since I dont have a broad knowledge regarding this topic. I
will do my best to provide anything needed.

Best regards,
Frantisek Herink
