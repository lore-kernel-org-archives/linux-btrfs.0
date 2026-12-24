Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113282;
	b=spr7x6uVsEjqZQIg1pcx4VMLueCCvLFcI1mp+dLdfmEy4PO3N0A9FTeiHAlZv5oOMqsP
	 acYJYIJlqjTjCTXNct7o2lyOVZ6+Xf8hBZmsfz/eTq1jThIieZbYn5hK00SjlRnF+Mswr
	 sMZYfP5SMEFhR9ydDHAJzhy0hDp2EX3hHs6NNfdfThWBCU+FDWKvFasOziLD9zCSOYNeA
	 TUH6WLLwq1wEHLeVvsFDTTi5OearOIW7iij+8NiDbpccCnnqzTAmJOq0MV20m6IRDOtU1
	 zbx5LbqOCRbHD0ad84xoFCobxwmuWsQ5abyUyOOQXyCY0TuHo8kFZILULZZuTVFN6xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3jPKigUY2PmIEgeCpcVLfLHy+qT8LEg3kZsPN/k1Uj8=;
	b=nQ+QqqRbpWKHcaZqwewyhhrgxeZY2whr7pWsHz410VJgh1ljAEPe2/7LTqi29obFd7Y7
	 FYIQvNoBWOOwJHoLI2pdZyZeVhTBmQahG4/csH9hPvP+GA1zC4/xqTF+xk7qvrTRj1WPq
	 n6mmWq23O5eLbptUkRyjz1boWkxuG1TDO6T87hK+aLanfZun9DfZAkC5bpTHbEhYGTLe2
	 sCijDFkejurcVa8MP/zLYjpBnjzoRhS4cpDm+ZHhAUS7O3lvIVxmyGdV3TnBj8i35kL1Z
	 H2w+hGeoUnmjphZceSb/0WardkdDnKO4Fm6OSCQQAfqMsnJ0j2XGUoOq9E70m6oOSVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJH8s9Bj;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C1F606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 11:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C1F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VJH8s9Bj
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f14c448f17so531833f8f.1
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 03:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113280; x=1798718080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jPKigUY2PmIEgeCpcVLfLHy+qT8LEg3kZsPN/k1Uj8=;
        b=VJH8s9BjJOWfGL6I3IVEMRzUkWUDW09/YXa/Q9U0cUp9otP4byfe1qTZTPy7RYm/Zh
         J06OFNDHfRgM71bOc4VZjpZDO4x+Qyt8b4n3/rU9h0GEo9U3PLd2UXJoPcf+/Jm6nWDT
         lSM4bEFLwEmvMoHQ3WChDHJMuO6ueGk06rttW74ccTVsYtGSjedjiwzpPAa8/RfI4e+I
         oStbL8cdhMTpXLJjCHzB/bNe1S8XAMPlmW76hNo+j9DubGTb0Jmwg/oC0X8tYx07bZ4g
         wU/WYNeIyzwOS0mA7lnGCLBMA1ejwJw6udO21NmCZW1zGz5NZJbVIT+WGepqXUDCxHEj
         z9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113280; x=1798718080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jPKigUY2PmIEgeCpcVLfLHy+qT8LEg3kZsPN/k1Uj8=;
        b=CfI5w/bKPI8rgxNIs6DDLHfLnqFC2z3Brblo2lIL+d6D30F56ZYDIP3UNQqd+BBmYL
         Oitdc/Ylu7R53pWLJruYv2D1EgTM0rlqzePfE9DuRKr2V/gPM6boBVkQxtNjTtm6AvPr
         HXrm5PV5wFN+tBk/rxNBalY+DdbFZE69MmO3N/oxKdECX2wDlQlJjzKrMNDuZk9eiX3p
         wnGC3Gdcbxw9TrWKDByY/C9ETdE7nqn17celjSbZsBTsXJ50FPljjQNphNDR3zgLI8WD
         AGDLsy7f1uJffZ7rzKgTAKc5HhOiqBgAr1uWod+JOrDfGP3kt+bFk2LeywNGnxIcbwqs
         T06A==
X-Gm-Message-State: AB4q+uHgnuwZy/s0HToFDEebgOrgntm3JOM/Jca0U+Jw06mOfGcJrZXk
	PjeEC7pwOM0GoyPqSr3536RvIOzANkKn+uJnS53iFyiKZPKorY0fu4+g
X-Gm-Gg: AZFdTZdkKdbTbihrCjXRngdYGMfl21dVe144nv3UA0GqwJrdarnFwOFJ6rLc2mBD0zE
	c5jJkQEF6j4efBdqny0vioMr3dDBPL8riX6k3HYYy0Q7DN92jbYkurBA6c7jxyCbUKIUkRLDEIH
	twy6cmu78gku3Wn64jFPRKreoSIFOjpLjw/LLtNIIFZzlhVtvvhlYGPlJ19TbG/J1mheRNLib2j
	kWBaxqomI59ShyHdILcrxTbPo1l1YWLiPaCpq1JlQAYKUR6d7upQmirMpf49joGlM8hUAsCjoPG
	Lt5uswSY99lwm+YnZpokgPCZXwEyYcL7vdlzGwK/Mw+mBX8aOeD4gGAXe5GqOtZXYk0LPKhsjQv
	/aq7ds6eJ2ILV9KjL14X0EcbI0QAgnGpEfZfkkBezf6Z2yD+JLmcSUEGwrBQmqUTgNY2YnXDJE1
	B+pb01hjuYbCI9SOUAhwVwbQx2HUXgFcExOlK8QSDwadZlpmDYW/g5eZHFM86Fg0ZmweBr6JyiJ
	/gXQfg3cN6HrVhKt+9vplNUW44hjvcLedQUh6PRfkBybSq7GWcJd6TnRjHa8PHZRR9xZwySyhve
	o9ZKt4CMvtbO+Ott2qBfEyhOjC1cWGLGJkAu9X1SpYty2ilChDU1zgTgnKrK4LrljkFjY6kblaj
	Ra+kCjQfcH1QGmN0auYJuWvQ6UpiSzW2TTj+t/eulSw==
X-Received: by 2002:a5d:4d42:0:b0:4ef:ce41:c36f with SMTP id ffacd0b85a97d-4eff7c2a2bdmr14779436f8f.26.1798113280261;
        Thu, 24 Dec 2026 03:54:40 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm34255250f8f.21.2026.12.24.03.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:39 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: [PATCH fstests 0/2] btrfs: test RAID5 parity after a replace
Date: Thu, 24 Dec 2026 12:54:36 +0100
Message-ID: <20261224115438.876450-1-caberliner@gmail.com>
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

Both tests are for this kernel series from Torstein:

  [PATCH v2 0/4] btrfs: keep raid56 P/Q correct on the dev-replace target
  https://lore.kernel.org/linux-btrfs/20261223-btrfs-raid56-replace-parity-v2-0-d994f401eff9@gmail.com/

Without it, both tests fail. btrfs/372 passes with patch 1. btrfs/371 needs
patch 4, and for the second half also the change in my reply to patch 4:

  https://lore.kernel.org/linux-btrfs/20261224082522.400128-1-caberliner@gmail.com/

Christoph Berliner (2):
  btrfs: test that RAID5 parity matches the new device after a replace
  btrfs: test small writes to a RAID5 during a replace

 tests/btrfs/371     |  91 ++++++++++++++++++++++++++++++++++
 tests/btrfs/371.out |   3 ++
 tests/btrfs/372     | 117 ++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/372.out |   2 +
 4 files changed, 213 insertions(+)
 create mode 100755 tests/btrfs/371
 create mode 100644 tests/btrfs/371.out
 create mode 100755 tests/btrfs/372
 create mode 100644 tests/btrfs/372.out

-- 
2.98.0

