Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234260;
	b=mwNKSHvY8XC/UnecduCp7Lnrd0jqQA07WMw6hsXPzTG+wzxAn3DXUhn6za9QTZP8l3Cq
	 Q/Oe23Kmlm+dbbieh9nP1UEWAiavcAMXy98CKVLKuQYlcIx24Z+kds9qUhj8rLNVfWR/7
	 Ymmzp6EPncLgh3e89otpB0ymKr1CjevCvWC6pHQi+Lc4pWtgxcgCZkbiLmIKWxhJF5P2h
	 SbjGkxRW+fX0vAYgauYdZm6Y6tJPXPqBR4xsyjTOUYaxJZKKrsjVaevAn1vKcoKG0dg93
	 In1ICnkxa13pFPC47sWaL6nQrHoHhJH/Mmp+qORGw2VGSZzCcy2R+imBTBRFNb6P4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f/LypZhU97X7fCLqyDP4pv6bqaskAdG9hLQ7szNJ89w=;
	b=SZ21BQCkDNFvDwVn7Nra+gz516h2sZn7IXREnp8VR9bMA/Gg6+wkaUxojZhgIgkbTcA5
	 BGVdfqeJ6b8yvRCidzb2/a0CUJwGF8gKGnqQ/PTZTRwGiT711zsd6mhC2yCVNz8GbQtjp
	 MhzFJqCehEgbImaPZ1Zc/h7pN2dwWtHsqZD0mq16fGB1RLNkoQiRwjIf65/p9Heb5+gMM
	 Q9i/soPntMGF+dHvt6srplSoD6jZrEzyCsBBvMpNgwrL4fOeX6j9mP/oyfsXGUsIhVyXF
	 dk7gEATNAL57UMjAcoxdukhXaUF3z9HM5RweoD0rdPS0l77bjl3Clh546r11VZ5qb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfdJ2dWo;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86078606A327
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 07:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86078606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfdJ2dWo
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1bc87b94aso62769a12.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 23:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234260; x=1797839060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/LypZhU97X7fCLqyDP4pv6bqaskAdG9hLQ7szNJ89w=;
        b=RfdJ2dWoc7/BEDPBQXtbi+r78MN5beppktRqtxCqEBo4bddh7HJps6whbLy5oUIopC
         ZJnPdrNIxi27XwDo7NDa71Ka2i91vUMCXkg9WmHWDGxhqSEv3LR6BdgSuk1Zm6l1WNXh
         tYmWEpm8SsgyiDNMRfFzBbEKKqgN8ZdEPTGAUAvibom6PTy3+VOWx/0LJexfv4fW3PVc
         B5Y1MNBGI2UwA4SNAWukWP5LApcl7ic2VB4cczgka2XePLRUW/9wz8CyfemAk+IFFdAu
         fcvg648J78yzulkX7BbUz7wR0y+Q17yalMekfb49hiscEBuYpPdoE6o/Tpj74cBZglbh
         oeMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234260; x=1797839060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/LypZhU97X7fCLqyDP4pv6bqaskAdG9hLQ7szNJ89w=;
        b=l1cHNfLJWmZjF9rzEmrfaloZE2SrswqeS4sNE+pe4xtx09eHdMU/ITOJnMOVnkngRr
         5I2MffeRzt5JXL46n0eZn+1JojTCt2SFbazH0U0g7kwCpijDFEF8AxPl7LXWzWBIPq0d
         oOkcChu7A4gSCBFF9chbBptVE2ussJo5egdlNHTnlcuJI2Nlype4SoFn0WGkQKXY5o/6
         T24B3Zq68nYt0yNtOBD4ynAxHZPsFxAwPESCx4rpgkaxigKfwe0/mk9EaDr1wSNqbTXk
         e7SpdUIw6PojxNyTbnQpcanYC4+rTzApR3nDpwb9MwxSHkBVM14URmNKvWvM8twnSxJI
         uC2Q==
X-Gm-Message-State: AB4q+uHBm2XXhcG9XL8FS67186Z58EQsHMfeWLJakCsu2Jfecyg5CtD+
	grFDNHVo2vG8RcAl04s5NcoM6x09hYjoPL5ufMdRIduZwMgsNp5VaijTQdlOmqwhISAogA==
X-Gm-Gg: AZFdTZdeKiefOurPI9RExoUxl1zN6Sk5Lo8EYv9XYMcO3ixuT9qYRtgLXPeLbsFxNPg
	uMR0S+6uoYfuaSM978iX+qF4qjLoFaypj4LLc5eQp6wxKDFAQmI6w3aGoxz+Vpo7apZGpzOCbrC
	ci0Pt4De8fZy9L34IG423EW4Fv9jHt+FqIbxCnkwvfHb75WYNnnazXPNEdZUb6ZscfE7flF8fsT
	WacJf1HYZIzxXXqFgr7DXJlR1tNzLzcBW5zqcoM73ELPWFlGUYghAVMSqfSpDu1Eg3mxDsgo49Z
	mELlt8arGUZL+X0O1YRLXumxByL7oXwEWZ6N7awqw4u2m2w8CPuQkXTYT6AGTQMCfqd1HspwTzz
	gh319Fr26hXWSJ9KGOyERQzr8yPsL+9zpuGu1C5dvvepKiovObeXSw/e+jTdyr3nKpKSm45zwnV
	qhkMD3Y1RmeZzGPr89+RevHgPoUj3g2flE5WGsuLLtlX6YQLpxMe4jdEIkbXhm2bpN5f9tGovXw
	YVB/VOgCxWNJH5vn/wK6sdGziTu84SmCJksIdK9DRJisJxz8E+DEOs/ju19vNLcVc+xLH5vwPqg
	X+v7PFi6c1i4cAVRanHWsLlcCf3EEpUYg//ZSUmPpPM10p9pnE0fxAqLcmdnT7lPBROdy8pAEDT
	iwsQU7YE3VjUHFqG30mD0TMGdL0vSYSB5MNARfbUmeCiCiacFhg4NPctq8b28dCsyFkNPtNUUPz
	IiSbPz7b0=
X-Received: by 2002:a05:6a00:2da1:b0:8e0:4cad:4928 with SMTP id d2e1a72fcca58-8e9eb2a2bd0mr4071641b3a.53.1797234259512;
        Sun, 13 Dec 2026 23:44:19 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff157sm2843536b3a.1.2026.12.13.23.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:44:19 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: cleanup the transaction if btrfs_commit_super() failed
Date: Mon, 14 Dec 2026 15:44:15 +0800
Message-Id: <20261214074415.189958-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <3be084435a724c5da3e82d75e6538bae8086e13a.1797232629.git.wqu@suse.com>
References: <3be084435a724c5da3e82d75e6538bae8086e13a.1797232629.git.wqu@suse.com>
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

Hi Qu,

Thank you for the quick fix! Handling this inside btrfs_commit_super()
also nicely covers the remount-RO failure path so a subsequent unmount
does not see an uncommitted transaction on a read-only fs without
BTRFS_FS_ERROR set.

I applied this patch on top of mainline 7.4.0-rc6 (07aa4b02beee) with
KASAN, BTRFS_DEBUG/BTRFS_ASSERT, and FAILSLAB enabled, and verified it
against:
- Repeated sweeps of our original unmount reproducer (125 runs across
  fail-nth=1..5) plus targeted unmount runs hitting both
  start_transaction(..., TRANS_ATTACH) and early btrfs_run_delayed_refs()
  -ENOMEM paths
- RW -> RO remount failslab tests confirming btrfs_commit_super() marks
  BTRFS_FS_ERROR (blocking RW remount with -EINVAL) and cleans up the
  running transaction so subsequent unmount completes cleanly
- Normal mount, RW -> RO -> RW remount, and unmount lifecycle checks

All tests passed cleanly (kernel Not tainted) with no ASSERT() failures,
KASAN reports, or kernel warnings in dmesg.

Tested-by: Yifan Deng <cucdylandeng@gmail.com>

Best regards,
Yifan Deng
