Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910422;
	b=Cv76GWbHBWS6m2Q9QKFWfjf0VFjf4Qk18Kg650P+1s4g78UbP1KH9vY3eIfQABNauDYl
	 tLxsRkUZAn4FWo8HyUWtV19vfKU7tbCePCZTdquxcgromfbkH1oJ5tzB5204iUyselE+Z
	 +y8AwtcBQx97dYAu+kUWfFmZwZxHfFb9B1PBYknzvW2rdGD4ZozUqdDRRpYtrzFVBTlKy
	 ssqj/DIEQFkbMP6HDYPGI9LJjVzP2frU9C9RscKwRYMI/DtGBEmo7YGC5+TfW3znK+iox
	 EnTO6Kel1aN2YBiKyLgnI82tx19QfT6cmOdJAJ/wWOypBNQ7Q0MCEltF3t0yvVarpkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tou2D+5G6NTgQ9PhwQ46DvH70btBxt6Yn8L25Mw8BDk=;
	b=U3xp088f6MZCGvVx14UwofD5mqcA/ffg3gF9otml+ByqnEVleKT2PUdOcw5pPXWchm35
	 lJkGlnCoN0EcatiA4QzxXyrASKA8fQAIQZpwpyDla1AqDM4NRDqZ1SXyQ0OyBO8UEdnMJ
	 egVGImx3s0XNFblQHHlO2GGGOOuLJNsBRiFy2DlSXNKEGk6yqy28f7SK58weBJDioakCl
	 nkEmfLGoNt/fzzVv9J3lMMo5T0P7RDOwChIm+84GUqHakLZwlf7ZoXeGlP3JPO3dtTYeR
	 BACCpQSLnHIR5MRRzz4GWQglfi17XuADEAID6jfh+/PKvvwjXPLJ7mx2VfrW0QfFaYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNndi+3T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 91361606A69C;
	Sun, 29 Nov 2026 00:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNndi+3T
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 541241F00A22;
	Sun, 29 Nov 2026 00:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795910422;
	bh=tou2D+5G6NTgQ9PhwQ46DvH70btBxt6Yn8L25Mw8BDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNndi+3Tc6jltgwk7XK53WyBWf1bAFEwR0X6/aSJIcCoi8wcdVC+4hr2ThCACfNGo
	 uvi777dkzOzz6EwHJD1I06pBQ05nagD5zO+vrz4esaewsCbvogzifOKk4nLaq/sL/c
	 TZehxl7K9YC8zHwit5Iiryug+X+VaUPR6gRpXxFx6lEbBDoVqSntGbXVb8HaZBOgLu
	 IqPim2xomtP/VLHtv1WDLSoREzxMKLzKWM57azTPsnVcJ5moNk0mZK50Hxo0DIjwaJ
	 HjJGa2dFA125g+x4dJJzQ/714HSQP60VCabAY2ll4LIMRW8NZrmKLhhjqugXT0rN9r
	 SYWaoU19Z6AVw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v8 29/29] MAINTAINERS: Add entry for USERLAND
Date: Sun, 29 Nov 2026 01:58:08 +0200
Message-ID: <20261128235808.2369970-30-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128235808.2369970-1-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Record maintainership and mailing list routing for userlands across
their uAPI headers, core implementation, documentation, and selftests.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c72a281a8167..579beed3f488 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29244,6 +29244,17 @@ F:	arch/um/
 F:	arch/x86/um/
 F:	fs/hostfs/
 
+USERLAND
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/userland.rst
+F:	include/linux/userland.h
+F:	include/uapi/linux/userland.h
+F:	kernel/userland.c
+F:	tools/testing/selftests/userland/
+
 USERSPACE COPYIN/COPYOUT (UIOVEC)
 M:	Alexander Viro <viro@zeniv.linux.org.uk>
 L:	linux-block@vger.kernel.org
-- 
2.47.3

