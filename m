Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721542;
	b=qbP5yLQAoSkfOCxBu4chKLNOkyCkEa/426fOKWpwYs0jEA3q7bzYvSsMQlvfTKLfXvG+
	 6jLQZbGaHbiBfvPLl4DoD2DDDQR87DZDQQiKURlmjS3g4oV1ZFCIxrJ6CW7jLrPA9osah
	 tnkfd2WmYvgr+fZ/o4f5x+YWPphZp7u4eIgzC6qF4tANfvzoDoVQdH74hxU+u08EcIQZx
	 xsXV7AbP14oA5rDsMAAeXzqlCgyCYV84vSNQAroYYocS6wemrdgkVQiCkK44bV79t8vGs
	 wQdyfvVzVF7/SCA+4GC9NJdRSMNOLktVCiXD/k4wH0e+KAbNTv5pYwHV1f8zXLRlQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721542;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rabLux5dLr2fTVIn20CahR8X8BKkOZ1XXEbOlM3O2UE=;
	b=a1iKyBI9Ks0906+AUYWO4VVo6mvMsQLQeJgvNLBnJLJlruAVdL/el9erhU6ZavEdyF5p
	 wMRJtXvlXqN7Q/WWgUSzm7ZYOL6O/ktcXRu3UZQuL1UxC8YywxmfXUgWgw+9rCuuRgyt2
	 r+A7GBtKF4YVUlXQUNWsvBMYzEE6PMXmFTq6fj1i4uaammoEz8I//MNSfAnpv36IVhuJD
	 sfZYtm5zIHKi1gmk6cjQKMz+Qi5qeGKDG7Mx/lphkWVzp076XUBAELM9nQHKzTPab+xuX
	 gISoYZfVG1DujjyBPfjfPTXTDoa8CAXayfFo9Fl6fIAXkm2W7ywsWwa6yw4nqC+5vGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=FOpERdnl;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699BE606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 12:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=FOpERdnl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798721538; x=1798980738;
	bh=rabLux5dLr2fTVIn20CahR8X8BKkOZ1XXEbOlM3O2UE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FOpERdnl6d7DjMpkdsWOhn+o23oIv14MpFAFk5OFyynYJffYhnKsBM++bRcOdpIuf
	 fLAn0JJIFkfH+GWffSId8D40qxVdkSyeKEourEm9o5Ie1yotXH3WoBpy874aG2Or0Z
	 pPV9lwU15YiRAWjqVZVKKC1p9Sr67dSvtR1az9ZGhL6Cj3gXScgbDo35rnBLesicsj
	 82gYdlpnAf1Pa6GR3AwDg9CAR/Jjq0wq+7z+e52XJ7p6n1n3tMJznx3Xhnl1sSQ1bR
	 bQPMJIfNgjpHhed1LkXWIpafW7i+6dANKcK23tSHNuV0//QQ31Wc8Yvjo/krWe+DIq
	 F8a+QfCp12usw==
Date: Thu, 31 Dec 2026 12:52:14 +0000
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed superblock update
Message-ID: <YnhpSl0h0QVtgQojiGu9HEgXO6d1CTdBW7NF06Dl-YE0s6GLSyVTH9u-vkxBwqzjwS5BixdrCUkiutaV-ZuYPO4U_v1RxwTCJG1vc--ikiE=@raidlab.org>
In-Reply-To: <35198340-6ded-437d-8b19-2c4617ee1500@gmx.com>
References: <20261229125517.90320-1-mc@raidlab.org> <26440f8f-415f-4842-8b91-8ad548227d85@gmx.com> <r8S6AX8OOI-gzHsydA3x7DlIOyNrwwlGXv61IwGqz0eqcwRxFemXwQK6qHTe6vn1Tn-X9kTm7aIPnokyRnjtIM_HD3bCQywAdRyzNu6Fdig=@raidlab.org> <4da7ac40-1432-4ee9-9cb0-84590ddf8bca@gmx.com> <35198340-6ded-437d-8b19-2c4617ee1500@gmx.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 35a91be69c4ff0c7585cb103b1725563c4ad33d9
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

Hi Qu,

Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:

> Sorry, but your previous example inspired me on another situation:
>=20
>                Disk 1                     Disk 2
> write sb     Gen 42 log tree X       Gen 42 log tree 0 (write failed)
>=20
> Then we fallback to full transaction with your patches.
> But the power got lost before the next transaction even submit any super
> block writes.

Just to prevent any misunderstanding, do you mean this situation?

=09=09disk1=09=09=09disk2
commit 42=09gen 42, log 0=09=09gen 42, log 0
fsync A=09=09gen 42, log A=09=09write FAILS
commit starts
power cut
=09=09gen 42, log A=09=09gen 42, log 0

> Then I think we're back to the same old problem.
> Disk 1 has the log tree but disk 2 doesn't.

This is not a problem, the fsync has not yet returned to the user, so
he was not promised that data saved in log A are safe. Either disk can
be picked at the next mount.

If there was an earlier fsync that did return, both superblocks will
have log trees with its fsynced data.

> I have no clear idea to fix this, as long as we do not have a
> sub-transaction id just for log tree, there seems to be no way to
> properly handle it.
>=20
> Or did I miss something again?

As said above, I think this case does not need to be handled because
fsync has not promised anything yet. Or maybe I am missing something? :-)

Thanks,
Miroslav
