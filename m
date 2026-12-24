Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106873;
	b=ShLMgvAA5RvEK50W/ue/qTGnnh1678mlpSf82k6C4iAW8l78XFinsJBhZ5DNd8/a9CNr
	 WyLphmu70oGNBWxJE5kM61keMJSlcPYhtuKUt8z4D7VLJ6Y2BblwFgtdqKwPuEidv6x/u
	 SCmeU7j7cZkqboG3Dgm1Twavu2lZR0j/dqTDGEpNHXEDwZ8p03eA0WklQbdO+XHXERhxz
	 OAbnDKhT5Tznd7oNAN0xmc5FJOO75h1VfKKfmMYMmGc6PXKH5nXk6hfqHYJGkJjlXNnxa
	 Ryv2GgnBNsmQ/Qred7VBsgFJdDUxaYKQQJfjjQA4pCN7Q32MtM7YiWH4ldNyLG6o1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4UOJVYPHrpIZYA6bfH10ZLc1TQ9YjFUnZ46MNI7ostA=;
	b=Tw/5T+fg5AP8d2NY8Y6tQ1osaZICTnZWDC7TXSikV16nJKhJPT6DJLue4cRj9YGyo/EQ
	 4Gldir00vpUto/5MGcnWCvPjCZTJmMRYeOZ2PzUsRCd7QsI6r1Vpl8BXcGAhpxyge/Sti
	 DYFe5KfNyBN99m38CDXdMWD/tbXLyh92lzfX1uQGVfX6a01nITVO3XoGduH0JMEt2EQav
	 foI/nbtrrTLNU0UVut+9Mlxmj08dRlKCSrYy+vA9qBtqoPT9Vx+0gyom64FjcpxSFcGY2
	 s5WIlqDx5ee1FaPiqm/LuK2NLnx4wTE+xHvOoByI61kFWn9Xuc+V3srfrD2GsokNW/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL2BsShb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12014606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 10:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12014606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL2BsShb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so18795895e9.0
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 02:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106871; x=1798711671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UOJVYPHrpIZYA6bfH10ZLc1TQ9YjFUnZ46MNI7ostA=;
        b=GL2BsShbXO6k6on82V/M20001BHi09hpdwJMr1Z4Rd56rATprNgXQqzGFzlcTyBoJ8
         vqdzZ6g8neZ4xrGansiolblFDNc1Jccv8nLeyGHR5Bx5mELskd93PrgZ+05pQguW1B4g
         p2HhPSiOD1BCzxTRLEdLWCwtiVUO+qtu6xe6K5vabDZDBWyBB0GHSxpSQthz4jABnilr
         QYsmGSkswW/J+xGMdBIyutG27vWNIAXSu74OcWxLhKZ2wpU+aMtV2etYBP/9FAVGnfe2
         Q37tEvXowI6YOrsgmbKcU+5aIhBxDyOzTabIQ0buD+lJv0fUUcHcwTtKaLqCVNBScdTB
         hXiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106871; x=1798711671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UOJVYPHrpIZYA6bfH10ZLc1TQ9YjFUnZ46MNI7ostA=;
        b=gegE8GQvXeUiZdIvW5a6yF5NLg3/JW3JEJuvGE6oSbR0DyOXg/W/l3c9g3r+W50lt2
         SAhbplkiNcfrDYNnxO7qkme5kgRjemsinK4CKWKirh9MgAOhdd2mBZeFPiUvtfm60vmQ
         zDSEgRgCpuxtlF21DUnatUWi3k8GyDi2ZH8dud7+TLX8+Erq3tigYe18IKBTodnAuEZU
         58VxFMU50dfkFqgadopdX8iZ3YpF2wc21t7t4IcLIQsnU1Z/8a59UDalr1cOGHRhF2KD
         h2bbyYkSYZZ7NLXpVnkOgIQtiAhIscaHXKP1rt6WHZ3N8pExiU7LLHERfyGnFyypIbPa
         MUjg==
X-Gm-Message-State: AB4q+uEHKCAPbfmHrTLrjGUJRo8vY5lzsr8hxH9RoX8CMTudolxe8YEh
	wzgfRPpF+s4KHrVqn+BHaiBz5EVrA/lqNo+HLBD5p+QIMIEiCYtCojTh
X-Gm-Gg: AZFdTZfUnGGDkC9kkZPx3PzPGjPcXVG1WyY4EEoYwF0LH2fmEIwZ/BQ10uF9l4LqXXV
	AiZNLqA6AO/yfA35nP6OnySRYlqbscvai1lb9oLOavckFrF8NGOVdJvlfhUAWoouEr2lUMoh47G
	CZ6kqL9soaKHFzhEE1Qs8gs2zybXy8V3IicyqS+V8PE5spHKZN08I1z0x8PD2ssw0Vy/6IHSVdq
	g/A7Yy8P/9wNFzxJjykbcmayZPOUblj6FaULu/IBkxvi7azyoE5ZjzIqYAfLfrFR0zfeOYEFulK
	QF+Cpz2yhzlq1kuRTYobVYwblppzE891j+FkTGRwrqvaU68gXqTvr+utL5uMvmF0y84qOFUIb4D
	0COvKHYWRdjX3lPG0aZkQx/wl2HaFLt6A7gsUpKnk80uIEN1QpaRNw0Hcu3tV+vt5RncFJThB+I
	u6pzI9O8qCSVqU3SpNYdZS0voCFiFWDIEYNtulzqD2a2nsKfqJoY1TEsolxaAC05+MhUtipLI0R
	/AtxfXB30HENlkF+O3yDzYkjkSUSmuCIvuiY8Bd+ACwj+WVa6vzzXR4yDeADTxLiSGISCOw0s6m
	pjV8/iCTzyD4F6+htFplPniW7eTBZ9tyiYTyYCnK9LCPOXidXXbFYm3/YGSQ9XYw05Cq4/rlHO4
	b0y94JB1yiQzsRalcNjzewM2oqWYIEYe9Pp1V1X9CPg==
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr104454335e9.19.1798106871533;
        Thu, 24 Dec 2026 02:07:51 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm374226815e9.1.2026.12.24.02.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:07:51 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests 0/2] btrfs: test RAID read repair and degraded RAID5 reads
Date: Thu, 24 Dec 2026 11:07:48 +0100
Message-ID: <20261224100750.564578-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Both tests fail on an unfixed kernel. The fixes are in this kernel series,
patch 3 for btrfs/369 and patch 2 for btrfs/370:

  [PATCH v3 0/4] btrfs: raid56: read less for rebuilds
  https://lore.kernel.org/linux-btrfs/20261224100735.564359-1-caberliner@gmail.com/

Christoph Berliner (2):
  btrfs: test read repair with a different bad block on each mirror
  btrfs: test degraded RAID5 read with a bad block on another device

 tests/btrfs/369     | 103 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |   2 +
 tests/btrfs/370     |  83 +++++++++++++++++++++++++++++++++++
 tests/btrfs/370.out |   2 +
 4 files changed, 190 insertions(+)
 create mode 100755 tests/btrfs/369
 create mode 100644 tests/btrfs/369.out
 create mode 100755 tests/btrfs/370
 create mode 100644 tests/btrfs/370.out

-- 
2.98.0

