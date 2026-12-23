Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026671;
	b=qHczTWZxNt3jkn/1VEkq9Z7h/RPxUBWOwcxFSqoY5ts/vkeNtRJi+GP/ZrFZOkj+PJZf
	 T7sNgB3H1NJhgrertqlRlMO50HaX1wjflnwlrUsOvApajc2In3RAwakX8PZGFF0GptA/n
	 Bnqvr+N+7yTqhkdSbYCWtjj0UDO9vSCOni68sXFxRXyjmGBUUkRjtv9D/1JjN4RcJhWhL
	 ycUpHpx32YLl7wdtcf1S8ND1g2mn2pjSKZE++m54cSi4K0WNqFMJODgGWAzNo7LvMcZd1
	 lv8crsI7iCjJrykANo+Gmb7QNwdw9Uv4bp5yk1OyJlzUjX70A2BRh2wK+E4Wk3t0wJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A/GoqlU5Dhe6Scw2zsY7tN/37TRylAONWcwPd7WAJUo=;
	b=taGQ5Pb2eKOYc1YpGGZ78e4jSRanu3B0mA3CkFjKlx/Xgkq0cFpFzUoPpvS2WcIn9tZk
	 nSMyjJ8vrxLInGjyVhAkvmyO4KAeCttt6uLgAgVEb8YmTJNTOZLf8Jp0DEtC6SiU2ZzYm
	 gBOVMcpJT6OYEh4JsKpjO+lgbP9OfiP1Kpb+6gvcgHKz30lkZ0Lrw3+GLTrjRrXMilAZf
	 X6CxF4lrc9gqIWDPuiDsHHMKgIQ3f4lseWMxqtPROf47NKt/ABscPEw07VFSvt1Alfgil
	 iHXFBOEDaYXyfMHMWcFDHkDotnhhaDOEKrssNAq32V7Hgmn6vPLuKXtQz2I5xcdjBBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyLMz7Dz;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564F5606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 11:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyLMz7Dz
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso14649815e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 03:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026670; x=1798631470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/GoqlU5Dhe6Scw2zsY7tN/37TRylAONWcwPd7WAJUo=;
        b=OyLMz7DzG1hPnnVluJMfa/nIAU5YQM/Al7shKXFRJDjHB98YdL++GiEJ4Nd/+FmgOE
         pmvAWMLKtf14XOfqrbRZ8mGOE6zih5zkJfFN+DctCA5b5La8Bjctul36C7R62dIeLNfF
         7SBa3sAuLwBMO2tFLATxzH1dm/4M5GBNayJpwwFMiK78ZtkKVpCV41VTBy/GDLrEAe9s
         bOAuL7ITh1ZIbdObwjPI8XmxB6kyjfajL3+xNsL2Ki1jKkJrSLJyOUTgSLBMGWTkfS9l
         6BToe0wmz2Nr/6qPac+6bg378/2ekTqzMNitUOVQc21aOmhg4CewIbKkekf28R1VBE4H
         xEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026670; x=1798631470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A/GoqlU5Dhe6Scw2zsY7tN/37TRylAONWcwPd7WAJUo=;
        b=NCqTNgVwuXTUYm6lKjSoUAM0JigVpK/6Ljiymo7s3r3wGIdWq4eClp3+fvne6g+X0W
         YxVKMgx5Vgj14qMSI5BfxOa1wkwrAGlO0otp67G8JRF5jc+4z3CqCt5FOaSfKS7uekvG
         c6lsBw6VFd0N8iSvTJKW8O7KCoa4Ug+krGwht3VUjqkG20mOr3VXAX/bJSay4oYoAIr8
         4lBFwaHRLIxGFQK2FKZgLtYLo4264CQRO2tAEQvMFwSb8+hFr75g7GIYVddFM6EEAcQd
         XIW/YLRQSkW6Cva8kPm9xuP3cHtgMkfVSTSBlZCISuhtgVlAD13jMQFDxrG5VJ0HdlYA
         1kMg==
X-Gm-Message-State: AB4q+uF7lP2ROw35izsVRrNefiVQF/nocO3l/fHpf42TJCYPo/s6/OOV
	0xoKBJOJPlwn1fSChrOTwxEd2lM882yQ8/K0pRVrcpolJr6QrxOJ7Z+NFVg3hquR
X-Gm-Gg: AZFdTZedDWh3otoYppsdVZ6fAmm5rdom6m61Yyr3gdHvLvYGkJn8mb3DpBlJOxrpt+7
	HpVcJIUCdfkeA9TWLCtsCkir7iBUmTOBkZaWaXJBeiNrPPR6drkeRCAMQvMvw7QjSMiT+pxhveK
	1jsfYqX76zrJpJ6OO6ASSgsW6qXNtI4hvxxB/09lBcb5S7UquQTgD+/AbqerK7wbeFOMiiIk/SA
	JhyE4il9Fg3Cp9kf+KD92QeWXuTLQPUJ1sIhYr1rvXrZrpqDe1UK5pG4pLlu6u//KxZUmSRoR9q
	COhH8wYRZybPlc+yS5oqt5m4CC8KvAFjgbGTRq/aiUtbggcZqJG3U8sLsYIm85QGcKW4+C+nCHk
	MdBDvosmVg3oy5h7tvObt5AggJBbim3/asDKlK3454C/fm3Y5wY0w34oHk5lHRm/a1B1ry3ad1K
	IE4t2S4MBz8nkEVB3D3SkTXUObaYFJSZj6N2mom6CxzWo5V/VZuc4J/X11N0zKEaoPZhq3WR3Tv
	4V8yxNGWUoUrTKOxazEwdxv566AI+fbwVH5Xtr87Fpkt9JfddLQpF0QnglTlb/4bwkp00lCxnQe
	3K6gUXFnDmpVu+t0VUAN35/8Ik6ic0RgjaI29kGElD/gNGbPkG4qp2YZ8VXBuK1H3I6LQv0Pjwb
	DBCM3TCmMDeCQC2dxHVOpVB71YEsax9vs/xkxrKMgzw==
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr108368215e9.30.1798026669466;
        Wed, 23 Dec 2026 03:51:09 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm244000665e9.1.2026.12.23.03.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:51:09 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>
Subject: Re: [syzbot] [btrfs?] WARNING in __add_block_group_free_space
Date: Wed, 23 Dec 2026 12:51:08 +0100
Message-ID: <20261223115108.625524-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261220152139.129510-1-ngocthang2710.1999@gmail.com>
References: <6a791c94.01d0871a.3a0d52.009a.GAE@google.com> <20261220152139.129510-1-ngocthang2710.1999@gmail.com>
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

> The -ENOSPC comes from find_free_extent() skipping block groups of the
> old profile while a SINGLE -> RAID0 conversion is stuck on a full
> device, although they still have free space. Testing a last-resort
> fallback to block groups of the same type with at least the same
> redundancy.

Your patch also fixes a data loss after an incomplete RAID1 -> RAID5
conversion.

The free space in the old RAID1 block groups is still counted as
available, so buffered writes succeed, but cow_file_range() then fails with
-ENOSPC. That releases the reservation again, so writes keep succeeding.
Apart from dmesg, only fsync() or syncfs() reports the error.

With the script below on a recent for-next, all 2000 writes of 1M succeed,
but only the 570 files that fit into RAID5 are good after a remount. With
your patch the 394M free in RAID1 are used too, write() returns -ENOSPC
after 964 files, and all of them are good.

It doesn't help for RAID1 -> RAID6 (4 devices), as RAID1 only tolerates one
failure.

The block groups are skipped since commit 2a28468e525f ("btrfs:
extent-tree: Make sure we only allocate extents from block groups with the
same type"), which was a fix for a fuzzed image.

Do you plan to send this as a regular patch? I have a test case for fstests
that I can send with it.

Thanks,
Christoph

#!/bin/bash
# Needs root, run it in an empty directory with 3G of free space.
mnt=$(mktemp -d)
for i in 1 2 3; do
      truncate -s 1G img$i
      dev[$i]=$(losetup -f --show img$i)
done
dd if=/dev/urandom of=data bs=1M count=1 status=none

mkfs.btrfs -q -f -d raid1 -m raid1 ${dev[@]}
mount ${dev[1]} $mnt
for i in {1..800}; do cp data $mnt/old$i; done
rm $mnt/old*[02468]
sync

# Convert only one chunk, like a conversion that stopped halfway.
btrfs balance start -f -dconvert=raid5,limit=1 $mnt

for ((new = 0; new < 2000; new++)); do
      cp data $mnt/new$new || break
done
sync -f $mnt; echo "syncfs returned $?"
btrfs filesystem df $mnt

umount $mnt
mount ${dev[1]} $mnt
bad=0
for ((i = 0; i < new; i++)); do
      cmp -s data $mnt/new$i || ((bad++))
done
echo "$new files written, $bad of them are bad"

umount $mnt
losetup -d ${dev[@]}
rm img[1-3] data
rmdir $mnt
