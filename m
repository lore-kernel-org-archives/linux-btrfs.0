Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655401;
	b=ReWdvyUgr1DXhlBycsjFZeJIsEGfsZNuJIljhe6MSsvC/uL3gD4WFT1K/Gv+3toAPzXu
	 kjFnJeKViH2nTXYhaoIXTPgQ0KqbWg/ubcZVSFP+0E0zOxmNPWSRAWvUckbdgnqBiLisE
	 gQOH9RK49Mh1/Jl0xfs611r61lf3iMDs0GT4mRaoUzKIpxL1K+YwqseJUoGPeLfwkHatC
	 QfbtCtnmB03sGLtxNM3loBv8iBCoGW+N896WG2wbv9Gr/EOUo1weGXX0RFX/ITafEHscq
	 JHeRJWqdLgpnInhjSZ3w5Qt3579FqIM1ZIRKyBdzWyOP7SqjcaVpqyv38/QH+Ox7oKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AK7qNycamRUTge3tox2QapDMPZJ5Fd9eJpJZ5Ck5GeA=;
	b=Gi6PnUNTZJsqdWhhni7Z7RzBoig7hiuOVIX3KtS2bSVMCCkFq0+vcwE5vfEJzo6X0KEP
	 9Ylp2+UDmBhZVBoo9qgvmB4C2m+skHPpxgPdsfRNwwXkEibnjSRpnznT98EMXdaLkKUrj
	 OGNFIhzGKwuSVKMbm8rvhs+QsSFl7OC52nRa5M6NIGo3DnlWhovQqGEPuf9HbZ2My0L4W
	 0lmCmh/GCRP7PtOvV+4USVBDl7HobYZZwXcMy1vrlaWF55xMjU76xjiRjhH8tNMv7/4tX
	 XSGI4bd1fr4K2O7BDkIMDhoKqqOkcEQcVkCsninLv0AaIZe4WjzKWHoYdvJfX9l42Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVmVwivI;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE17606A69B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 14:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE17606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iVmVwivI
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce14f6ba48bso203341a12.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 06:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655393; x=1797260193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AK7qNycamRUTge3tox2QapDMPZJ5Fd9eJpJZ5Ck5GeA=;
        b=iVmVwivIY0zwl0XQQBpO8cmGRPrumVC0iMgKHel2FReniT9++hhD13DJAcQ2Fa8Xj4
         8Wan1cw663y956lsEyS7VMSwnVmPUeSkdsqOJonUfJ9r6G089dqVjC1tg2Ycgpn2SOYO
         f/l1sa9HavZS/VbmtWKOrk1csc2VBFArcfJgPziZJkSdqZ+8r6es6dRtdZEgRnGIMegH
         /+5Pm/0/tJl7W3evbrG1L/MO15EVY2yzhnbW7/Qsg2p2cJcO6XGj5xyKbCN1LPbGAcIr
         nP8fCdkoOPZXMxEaB4ZZdox2G7dOgoznax1C7hTmFhEyenJ9CaBgz38fodpbYzcsyqMh
         W5MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655393; x=1797260193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AK7qNycamRUTge3tox2QapDMPZJ5Fd9eJpJZ5Ck5GeA=;
        b=NCSyZenjfSpoR7ZAbeA7mYvxhi2NCkYIi4XFTrSQeVbJlZJTLvrGGrybmcEuZGOacg
         Sm8vwq00RoiF+Qk1zjtAayGUeGzYjw8KqTCD4FJBPmdthz/7Qf/iI28uvhg/fu9nZJE7
         zAios/cHKEDq8jr8fj7PJhLN3/qjo+GLJRsCbEVdXlXxSzw4uAmDjjAQp5NZrjE6viFm
         NdQZmV/Yd9MP9ss14k87NrUmynM9drbB0uUHkRa7wk74GYCCYXOPg5Ms0BQUAoL4VTKA
         lVD9jKJGrqTt7sX3AzGC2AhQenL/5gOZe3OkKt6RFoXZWhi3Jj1XsG0EEe6PSIlDq//h
         ClvA==
X-Gm-Message-State: APuU4Z+ygoksjEeKhozjj4REUY9p4Zx8Tlo8M3IQTH6QnD21kbvdm90P
	GPFLbK0fRoYnD9XPDP8dpkXEF6+9voKhTlRT1A4e17aHT64Jr3Ur/cfQ1UYnML3YFLM6EA==
X-Gm-Gg: AZFdTZf6xya4QKyXDuUcF+k7mQMFHFq2d2dq2BsSMqF0m9t5v3qVz8Fv85KMndSto5X
	897gQy4C1IEexmRyxcHaDBzSQwddva+fuKofkxFjsVSIIIZqhpGg8jO/83jHCwJcso+5vkvUFYg
	h6JWTkATsb0XrJ5riFQ+FZQ+9sNXGbsPzhzLjxJTY6ioBqrQuRmpYvdq0z8vhV8u1dUZYlePmGe
	8c5BeS7VRoExq6HK01AJrSq2UTxz3k1GdVVGKaHl3AzXbyKZqb6PsVLnH1UxCFDLagc5IbZYPtN
	b08adQ6EQ4/2BYQ1XEFbYRS4KKeISkj65AKNK0RAj6g3DXGuGb9NiajnrjOl4Rz2lbW0VD/KI1Y
	qS3d8IwBp2EdwrBGLxLFxVg44+tUngDncrxGWwpd0meC7L/qMFAEBmwEKTQlVCeoWON/RiKIEZA
	IQT0ONcO9rMSqbGGUxK1I3dlZZ6j0dGLegqE4JAxgzWYiaDmMD1YTQLGRo3ZtV5Rrc4Vxzwsd5J
	OXCfvg5dH/02SIPUzOklJZ32I8fm38KMDEin+yqSNGVGrHs0e6rGae+M0lZzTAqg+B0C9AHI4zm
	kJOT3QK7SvFGqSBQp4LihaRzXQ==
X-Received: by 2002:a05:6a00:909b:b0:89f:b415:5f0f with SMTP id d2e1a72fcca58-8de2e9c4463mr9880505b3a.50.1796655392572;
        Mon, 07 Dec 2026 06:56:32 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::663])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm6253602b3a.12.2026.12.07.06.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:56:32 -0800 (PST)
From: W A <waautomata@gmail.com>
To: linux-btrfs@vger.kernel.org,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Dongjiang Zhu <zhudongjiang@fygo.io>,
	David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] btrfs: zoned: btrfs_commit_transaction() aborts with -EAGAIN (-11) when active zones are exhausted
Date: Mon,  7 Dec 2026 22:55:44 +0800
Message-ID: <20261207145544.21051-1-waautomata@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <51050f1c-5677-4ca4-afaf-ece6d887397b@wdc.com>
References: <20261206161017.50644-1-waautomata@gmail.com> <51050f1c-5677-4ca4-afaf-ece6d887397b@wdc.com>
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

(Resending because linux-btrfs rejected the previous copy due to a
quoted To: header. Sorry for my mistakes.)

On Mon, Dec 07, 2026 at 09:18:03AM +0100, Johannes Thumshirn wrote:
> Hi these are known problems and Dongjiang Zhu and me have sent patches
> for this as well. Can you try Dongjiang's series at:
> https://lore.kernel.org/linux-btrfs/cover.1795600611.git.zhudongjiang@fygo.io/

Hi Johannes,

Thanks for pointing me to Dongjiang's v4 series! I applied all 4 patches
on top of v7.4-rc6 (9d6d8bdd5ad5) and tested them:

- QEMU/KVM: the minimal reproducer script from this report passed
  cleanly (12 rounds without -EAGAIN / forced read-only) with no dmesg
  errors or warnings.
- Production NAS: booted the patched kernel on the NAS with three 14TB
  HGST HC620 HM-SMR drives (including the previously affected drive).
  All zoned filesystems mounted rw and are running normally under
  ongoing writes, with active zones well below the device limit and no
  Btrfs errors in dmesg.

Many thanks to Dongjiang Zhu (CC'd) for the patches, and thank you for
the quick response! I will keep running this kernel on the NAS and
report back if any issue shows up.

Tested-by: W A <waautomata@gmail.com>

Best regards,
W A
